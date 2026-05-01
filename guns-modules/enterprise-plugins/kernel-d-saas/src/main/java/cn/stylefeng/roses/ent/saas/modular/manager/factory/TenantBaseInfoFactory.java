package cn.stylefeng.roses.ent.saas.modular.manager.factory;

import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantAddRequest;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantEditRequest;
import cn.stylefeng.roses.kernel.auth.api.password.PasswordStoredEncryptApi;
import cn.stylefeng.roses.kernel.auth.api.pojo.password.SaltedEncryptResult;
import cn.stylefeng.roses.kernel.rule.enums.YesOrNotEnum;
import com.baomidou.mybatisplus.core.toolkit.IdWorker;

/**
 * 租户基本信息的初始化
 *
 * @author fengshuonan
 * @since 2025/5/4 10:46
 */
public class TenantBaseInfoFactory {

    /**
     * 创建租户信息
     *
     * @author fengshuonan
     * @since 2025/5/4 10:46
     */
    public static Tenant createTenant(TenantAddRequest tenantAddRequest, PasswordStoredEncryptApi passwordStoredEncryptApi) {
        Tenant tenant = new Tenant();
        tenant.setTenantId(IdWorker.getId());

        // 1. 租户的基本信息
        tenant.setTenantLogo(tenantAddRequest.getTenantLogo());
        tenant.setTenantName(tenantAddRequest.getTenantName());
        tenant.setTenantCode(tenantAddRequest.getTenantCode());
        tenant.setEmail(tenantAddRequest.getEmail());
        tenant.setSafePhone(tenantAddRequest.getSafePhone());
        // 密码要加盐
        SaltedEncryptResult saltedEncryptResult = passwordStoredEncryptApi.encryptWithSalt(tenantAddRequest.getPassword());
        tenant.setPassword(saltedEncryptResult.getEncryptPassword());
        tenant.setPasswordSalt(saltedEncryptResult.getPasswordSalt());

        // 2. 租户的公司信息
        tenant.setCompanyName(tenantAddRequest.getCompanyName());
        tenant.setCompanyAddress(tenantAddRequest.getCompanyAddress());
        tenant.setCompanySocialCode(tenantAddRequest.getCompanySocialCode());

        // 3. 租户的生效时间和状态信息，直接为激活的状态
        tenant.setStatusFlag(tenantAddRequest.getStatusFlag());

        // 这里暂时是未激活，初始化租户需要初始化大量的基础用户角色权限信息，采用异步，异步完成后会自动改为激活状态
        // 另一方面，如果是自助注册的租户，这里也是默认为未激活，后台审核后会变为激活状态
        tenant.setActiveFlag(YesOrNotEnum.N.getCode());
        tenant.setActiveDate(tenantAddRequest.getActiveDate());
        tenant.setExpireDate(tenantAddRequest.getExpireDate());
        tenant.setPermanentFlag(tenantAddRequest.getPermanentFlag());

        // 4. 数据隔离方式
        tenant.setDataMode(tenantAddRequest.getDataMode());

        return tenant;
    }

    /**
     * 更新租户的基本信息
     *
     * @author fengshuonan
     * @since 2025/5/5 10:29
     */
    public static void updateTenantInfo(Tenant tenant, TenantEditRequest tenantEditRequest) {
        tenant.setTenantLogo(tenantEditRequest.getTenantLogo());
        tenant.setTenantName(tenantEditRequest.getTenantName());
        tenant.setSafePhone(tenantEditRequest.getSafePhone());

        tenant.setCompanyName(tenantEditRequest.getCompanyName());
        tenant.setCompanyAddress(tenantEditRequest.getCompanyAddress());
        tenant.setCompanySocialCode(tenantEditRequest.getCompanySocialCode());

        tenant.setStatusFlag(tenantEditRequest.getStatusFlag());
        tenant.setActiveDate(tenantEditRequest.getActiveDate());
        tenant.setExpireDate(tenantEditRequest.getExpireDate());
        tenant.setPermanentFlag(tenantEditRequest.getPermanentFlag());
    }

}
