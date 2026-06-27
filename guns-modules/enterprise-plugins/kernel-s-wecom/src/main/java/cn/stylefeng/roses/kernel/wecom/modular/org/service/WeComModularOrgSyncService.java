package cn.stylefeng.roses.kernel.wecom.modular.org.service;

import cn.stylefeng.roses.kernel.wecom.modular.org.pojo.WeComOrgSyncResult;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

/**
 * 企业微信部门同步服务（modular，支持 SSE 与幂等）
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
public interface WeComModularOrgSyncService {

    /**
     * 以 SSE 方式同步企业微信部门到 Guns 组织机构表
     * <p>
     * 以 master_org_id（企微部门 id）为唯一键，重复执行不会产生重复数据
     *
     * @param emitter SSE 连接
     * @return 同步汇总结果
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    WeComOrgSyncResult syncDepartmentsWithSse(SseEmitter emitter);

}
