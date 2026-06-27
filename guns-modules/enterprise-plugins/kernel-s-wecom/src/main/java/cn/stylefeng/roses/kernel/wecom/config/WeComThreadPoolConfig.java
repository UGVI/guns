package cn.stylefeng.roses.kernel.wecom.config;

import cn.stylefeng.roses.kernel.wecom.core.properties.WeComProperties;
import jakarta.annotation.PreDestroy;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * 企业微信 OpenAPI 专用线程池
 * <b>使用场景</b>
 * <li>用户同步：{@code WeComUserSyncServiceImpl} 按部门并发调用 {@code /cgi-bin/user/list}</li>
 * <li>SSE 异步任务：部门同步接口在后台线程执行，避免阻塞 Servlet 线程</li>
 * <p>
 * 按部门拉成员是典型的 I/O 密集型任务，单线程串行会非常慢；
 * 但企微对企业有并发频率限制（错误码 45033），因此不能无限制放大线程数。
 * 本线程池通过「固定小并发 + 有界队列 + CallerRunsPolicy 背压」三者配合，
 * 在速度和稳定性之间取得平衡；客户端侧另有 45033 指数退避重试作为兜底。
 * <p>
 * <ul>
 *     <li>禁止一次性向线程池提交全部部门任务，须配合 {@code ent.wecom.user-sync.submit-batch-size} 分批提交</li>
 *     <li>queueCapacity 无需等于部门总数，只需 ≥ 单批提交量即可</li>
 *     <li>全量同步可能持续 1~2 小时，{@code await-termination-seconds} 生产建议 ≥ 7200</li>
 * </ul>
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@Configuration
public class WeComThreadPoolConfig {

    /**
     * Spring Bean 名称，供 {@code @Resource(name = ...)} 注入
     */
    public static final String WE_COM_API_THREAD_POOL = "weComApiThreadPool";

    @Resource
    private WeComProperties weComProperties;

    /**
     * 持有线程池引用，供 {@link #destroy()} 优雅关闭
     */
    private ExecutorService weComApiThreadPool;

    /**
     * 创建企业微信 API 线程池
     * <p>
     * 线程池行为说明：
     * 1. 活跃线程数 &lt; corePoolSize：优先创建核心线程处理任务
     * 2. 活跃线程数 &gt;= corePoolSize：新任务进入 LinkedBlockingQueue 排队
     * 3. 队列已满且线程数 &lt; maximumPoolSize：扩容到最大线程数（固定池配置下通常不会触发）
     * 4. 队列已满且线程数已达上限：CallerRunsPolicy 由提交任务的线程自行执行，形成背压
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    @Bean(name = WE_COM_API_THREAD_POOL)
    public ExecutorService weComApiThreadPool() {
        WeComProperties.ThreadPool poolConfig = weComProperties.getThreadPool();

        // 1、读取并校验参数，防止 yml 误配导致线程池行为异常
        int corePoolSize = Math.max(1, poolConfig.getCorePoolSize());
        int maximumPoolSize = Math.max(corePoolSize, poolConfig.getMaximumPoolSize());
        long keepAliveSeconds = Math.max(0L, poolConfig.getKeepAliveSeconds());
        int queueCapacity = Math.max(1, poolConfig.getQueueCapacity());

        // 2、创建有界队列线程池，线程命名便于日志排查
        weComApiThreadPool = new ThreadPoolExecutor(
                corePoolSize,
                maximumPoolSize,
                keepAliveSeconds,
                TimeUnit.SECONDS,
                new LinkedBlockingQueue<>(queueCapacity),
                new ThreadFactory() {
                    private final AtomicInteger counter = new AtomicInteger(1);

                    @Override
                    public Thread newThread(Runnable runnable) {
                        Thread thread = new Thread(runnable, "wecom-api-" + counter.getAndIncrement());
                        // 设为守护线程以外的普通线程，确保同步任务不会在 JVM 退出时被静默丢弃
                        thread.setDaemon(false);
                        return thread;
                    }
                },

                // 3、队列满时在调用方线程执行，降低提交速度，间接保护企微 API 不被打爆
                new ThreadPoolExecutor.CallerRunsPolicy()
        );

        log.info("企业微信 API 线程池已初始化：core={}，max={}，queue={}，keepAlive={}s", corePoolSize, maximumPoolSize, queueCapacity, keepAliveSeconds);

        return weComApiThreadPool;
    }

    /**
     * 应用关闭时优雅停止线程池
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    @PreDestroy
    public void destroy() {
        if (weComApiThreadPool == null) {
            return;
        }
        int awaitSeconds = Math.max(1, weComProperties.getThreadPool().getAwaitTerminationSeconds());

        // 1、停止接收新任务，已提交任务继续执行
        weComApiThreadPool.shutdown();
        try {
            // 2、等待在途的部门拉取任务自然结束
            if (!weComApiThreadPool.awaitTermination(awaitSeconds, TimeUnit.SECONDS)) {
                log.warn("企业微信 API 线程池在 {}s 内未完全结束，执行强制关闭", awaitSeconds);
                weComApiThreadPool.shutdownNow();
            }
        } catch (InterruptedException ex) {
            weComApiThreadPool.shutdownNow();
            Thread.currentThread().interrupt();
        }
    }

}
