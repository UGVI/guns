package cn.stylefeng.roses.kernel.wecom.modular.org.controller;

import cn.stylefeng.roses.kernel.scanner.api.annotation.ApiResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.GetResource;
import cn.stylefeng.roses.kernel.wecom.config.WeComThreadPoolConfig;
import cn.stylefeng.roses.kernel.wecom.modular.org.service.WeComModularOrgSyncService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.util.concurrent.ExecutorService;

/**
 * 企业微信部门同步接口（SSE 实时进度）
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Slf4j
@RestController
@ApiResource(name = "企业微信部门同步")
public class WeComModularOrgSyncController {

    /**
     * SSE 连接超时：30 分钟
     */
    private static final long SSE_TIMEOUT_MS = 30 * 60 * 1000L;

    @Resource
    private WeComModularOrgSyncService weComModularOrgSyncService;

    @Resource(name = WeComThreadPoolConfig.WE_COM_API_THREAD_POOL)
    private ExecutorService weComApiThreadPool;

    /**
     * SSE 方式同步企业微信部门到 Guns 组织机构
     * <p>
     * 前端使用 EventSource 连接此接口，监听 event=sync 的消息即可获取实时进度。
     * <p>
     * 以 master_org_id 为幂等键，可重复调用，不会产生重复数据。
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    @GetResource(name = "SSE同步企业微信部门", path = "/wecom/modular/org/sync/sse", produces = MediaType.TEXT_EVENT_STREAM_VALUE)
    public SseEmitter syncDepartmentsSse() {
        SseEmitter emitter = new SseEmitter(SSE_TIMEOUT_MS);
        weComApiThreadPool.execute(() -> {
            try {
                weComModularOrgSyncService.syncDepartmentsWithSse(emitter);
                emitter.complete();
            } catch (Exception ex) {
                log.error("企业微信部门 SSE 同步失败", ex);
                emitter.completeWithError(ex);
            }
        });
        return emitter;
    }

}
