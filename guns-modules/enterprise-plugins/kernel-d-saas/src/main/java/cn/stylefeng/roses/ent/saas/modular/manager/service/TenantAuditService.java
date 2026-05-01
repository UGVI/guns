package cn.stylefeng.roses.ent.saas.modular.manager.service;

import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantAuditRequest;

/**
 * 租户审核业务
 *
 * @author fengshuonan
 * @since 2024-02-22 19:32
 */
public interface TenantAuditService {

    /**
     * 租户审核业务
     *
     * @author fengshuonan
     * @since 2024-02-22 19:33
     */
    void auditTenant(TenantAuditRequest tenantAuditRequest);

}