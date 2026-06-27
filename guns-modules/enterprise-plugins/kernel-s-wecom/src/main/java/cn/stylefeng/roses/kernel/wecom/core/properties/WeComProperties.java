package cn.stylefeng.roses.kernel.wecom.core.properties;

import lombok.Data;

/**
 * 企业微信配置属性
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComProperties {

    /**
     * 企业ID
     */
    private String corpId;

    /**
     * 应用密钥
     */
    private String corpSecret;

    /**
     * 应用ID（供前端扫码等场景使用）
     */
    private String agentId;

    /**
     * 同步用户时默认绑定的角色ID
     */
    private Long defaultRoleId = 1671420608181776386L;

    /**
     * 同步用户时的默认密码（MD5）
     */
    private String defaultPassword = "1d910902918fdf950ed970bd36145775";

    /**
     * 同步用户时的默认密码盐
     */
    private String defaultPasswordSalt = "lpiGzP3t";

    /**
     * 同步数据时使用的租户ID
     */
    private Long tenantId = 1L;

    /**
     * 同步数据时使用的操作人ID
     */
    private Long operatorUserId = 1L;

    /**
     * 企业微信 OpenAPI 专用线程池配置
     * <p>
     * 主要用于「按部门并发拉取成员」等 I/O 密集型场景，详见 {@link cn.stylefeng.roses.kernel.wecom.config.WeComThreadPoolConfig}
     */
    private ThreadPool threadPool = new ThreadPool();

    /**
     * 用户同步策略（超大规模组织，如 2 万+ 部门时使用）
     */
    private UserSync userSync = new UserSync();

    /**
     * 企业微信 API 线程池参数
     * <p>
     * 调优原则：企微通讯录接口在企业维度有并发限制，触发后会返回 45033。
     * 线程池的核心作用是「限制同时发出的 HTTP 请求数」，而不是越大越快。
     * <p>
     * 2 万+ 部门场景：不宜一次性向线程池提交 2 万个任务，应配合 {@link UserSync#submitBatchSize} 分批提交；
     * queueCapacity 只需覆盖「单批提交量 + 并发线程数」即可，无需设为 20000。
     *
     * @author fengshuonan
     * @since 2026/06/28 14:00
     */
    @Data
    public static class ThreadPool {

        /**
         * 核心线程数：长期保持的并发 HTTP 请求数
         * <p>
         * 2 万+ 部门全量同步时，该值决定整体耗时下限（约 部门数 / core × 单次接口耗时）。
         * 默认 4：在 45033 限流风险与吞吐之间折中；若日志中 45033 仍频繁，降到 3。
         */
        private int corePoolSize = 4;

        /**
         * 最大线程数：与核心线程数保持一致，避免瞬时扩容触发 45033
         * <p>
         * 默认 4：固定大小池，并发曲线更平稳，适合长时间（数小时）全量同步。
         */
        private int maximumPoolSize = 4;

        /**
         * 空闲非核心线程存活时间（秒）
         * <p>
         * 仅当 maximumPoolSize &gt; corePoolSize 时生效；固定大小池下几乎不会触发。
         */
        private long keepAliveSeconds = 60L;

        /**
         * 等待队列容量：线程池内尚未开始执行的任务上限
         * <p>
         * 配合分批提交使用时，单批任务数（{@link UserSync#submitBatchSize}）应小于等于该值，
         * 这样 CallerRunsPolicy 不会在主线程上「代跑任务」，提交节奏更可控。
         * 默认 1024：适配每批 512 部门 × 2 倍缓冲。
         */
        private int queueCapacity = 1024;

        /**
         * 应用关闭时，等待线程池中任务结束的最长时间（秒）
         * <p>
         * 2 万部门全量拉取可能持续 1~2 小时，生产环境建议设为 7200（2 小时）以上；
         * 开发环境可保持较小值以便快速重启。
         */
        private int awaitTerminationSeconds = 7200;

    }

    /**
     * 用户同步参数（按部门拉取成员）
     *
     * @author fengshuonan
     * @since 2026/06/28 16:00
     */
    @Data
    public static class UserSync {

        /**
         * 每批提交到线程池的部门数量
         * <p>
         * 2 万+ 部门时禁止一次性创建 2 万个 CompletableFuture，按批提交并在批内 join，
         * 单批在内存中仅保留有限 Future，避免 OOM 和队列打满后的 CallerRuns 阻塞。
         * 默认 512：应 ≤ threadPool.queueCapacity，且为 2 的幂便于调参。
         */
        private int submitBatchSize = 512;

        /**
         * 进度日志间隔：每处理多少个部门输出一次汇总日志
         * <p>
         * 2 万部门若每个部门都打 info 会刷爆日志，默认每 500 个部门汇总一次。
         */
        private int progressLogInterval = 500;

        /**
         * 单个部门拉取失败时是否继续后续部门
         * <p>
         * 大规模同步建议 true：个别部门失败不阻断整体；失败部门会打 warn 日志。
         */
        private boolean continueOnDeptError = true;

    }

}
