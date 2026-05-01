package cn.stylefeng.roses.ent.saas.modular.manager.service;

import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantLinkRequest;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantAddRequest;

import java.util.List;

/**
 * 租户初始化的方法
 *
 * @author fengshuonan
 * @since 2025/5/4 10:22
 */
public interface InitTenantService {

    /**
     * 初始化租户的基本信息，将请求的租户信息保存在Tenant表中
     *
     * @author fengshuonan
     * @since 2025/5/4 10:23
     */
    Tenant createTenantBaseInfo(TenantAddRequest tenantAddRequest);

    /**
     * 创建租户的功能包关联
     *
     * @author fengshuonan
     * @since 2025/5/4 10:58
     */
    void createTenantPackageLink(Long tenantId, List<TenantLinkRequest> tenantLinkList);

    /**
     * 异步初始化租户的数据，包括管理员信息、角色权限信息等
     * <p>
     * 如果是数据库分离的方式，则需要执行flyway脚本
     *
     * @author fengshuonan
     * @since 2025/5/4 11:52
     */
    void prepareTenantAdminInfo(Tenant tenant, TenantAddRequest tenantAddRequest);

}
