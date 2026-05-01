package cn.stylefeng.roses.ent.saas.modular.manager.service.impl;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantLink;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.PackageAuthInfo;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantLinkRequest;
import cn.stylefeng.roses.ent.saas.modular.auth.service.TenantLinkService;
import cn.stylefeng.roses.ent.saas.modular.auth.service.TenantPackageAuthService;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.factory.TenantAdminFactory;
import cn.stylefeng.roses.ent.saas.modular.manager.factory.TenantAuthLinkFactory;
import cn.stylefeng.roses.ent.saas.modular.manager.factory.TenantBaseInfoFactory;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto.MenuAndOptionsDTO;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto.TenantAdminPrepareDTO;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantAddRequest;
import cn.stylefeng.roses.ent.saas.modular.manager.service.InitTenantService;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantInitLogService;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantService;
import cn.stylefeng.roses.kernel.auth.api.password.PasswordStoredEncryptApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.TenantSwitchApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;
import cn.stylefeng.roses.kernel.saas.api.DbModeSaasApi;
import cn.stylefeng.roses.kernel.saas.api.enums.DataModeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.enums.DataSourceTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.pojo.SaasCustomDataSource;
import cn.stylefeng.roses.kernel.sys.modular.org.service.HrOrganizationService;
import cn.stylefeng.roses.kernel.sys.modular.position.service.HrPositionService;
import cn.stylefeng.roses.kernel.sys.modular.role.service.*;
import cn.stylefeng.roses.kernel.sys.modular.user.service.SysUserOrgService;
import cn.stylefeng.roses.kernel.sys.modular.user.service.SysUserRoleService;
import cn.stylefeng.roses.kernel.sys.modular.user.service.SysUserService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.concurrent.CompletableFuture;
import java.util.stream.Collectors;

/**
 * 租户的初始化信息
 *
 * @author fengshuonan
 * @since 2025/5/4 10:23
 */
@Service
@Slf4j
public class InitTenantServiceImpl implements InitTenantService {

    @Resource
    private PasswordStoredEncryptApi passwordStoredEncryptApi;

    @Resource
    private TenantService tenantService;

    @Resource
    private TenantLinkService tenantLinkService;

    @Resource
    private SysUserService sysUserService;

    @Resource
    private HrOrganizationService hrOrganizationService;

    @Resource
    private HrPositionService hrPositionService;

    @Resource
    private SysRoleService sysRoleService;

    @Resource
    private SysUserRoleService sysUserRoleService;

    @Resource
    private SysRoleDataScopeService sysRoleDataScopeService;

    @Resource
    private SysUserOrgService sysUserOrgService;

    @Resource
    private SysRoleMenuService sysRoleMenuService;

    @Resource
    private SysRoleMenuOptionsService sysRoleMenuOptionsService;

    @Resource
    private SysRoleLimitService roleLimitService;

    @Resource
    private TenantPackageAuthService tenantPackageAuthService;

    @Resource
    private DbModeSaasApi dbModeSaasApi;

    @Resource
    private TenantInitLogService tenantInitLogService;

    @Resource
    private TenantSwitchApi tenantSwitchApi;

    @Override
    public Tenant createTenantBaseInfo(TenantAddRequest tenantAddRequest) {

        Tenant tenant = TenantBaseInfoFactory.createTenant(tenantAddRequest, passwordStoredEncryptApi);

        this.tenantService.save(tenant);

        return tenant;
    }

    @Override
    public void createTenantPackageLink(Long tenantId, List<TenantLinkRequest> tenantLinkList) {

        if (ObjectUtil.isEmpty(tenantLinkList)) {
            return;
        }

        // 初始化租户和功能的绑定
        List<TenantLink> tenantPackageLinkList = TenantAuthLinkFactory.createTenantPackageLink(tenantId, tenantLinkList);

        // 保存
        this.tenantLinkService.saveBatch(tenantPackageLinkList);
    }

    @Override
    public void prepareTenantAdminInfo(Tenant tenant, TenantAddRequest tenantAddRequest) {
        CompletableFuture.supplyAsync(() -> {

            try {
                // 1. 获取租户功能包信息
                List<Long> packageIdList = tenantAddRequest.getTenantLinkList().stream().map(TenantLinkRequest::getPackageId).collect(Collectors.toList());
                PackageAuthInfo packageAuthInfo = tenantPackageAuthService.getPackageAuthInfo(packageIdList);

                // 2. 初始化租户库的管理员、机构、角色等信息
                TenantAdminPrepareDTO tenantPrepareInfo = TenantAdminFactory.createPrepareInfo(tenantAddRequest, tenant, packageAuthInfo);
                // 持久化租户管理员基础信息
                persistencePrepareInfo(tenant, tenantPrepareInfo, tenantAddRequest);

                // 3. 存储成功后，更新租户的初始化状态，改为激活状态
                this.tenantInitLogService.updateInitLogSuccess(tenant.getTenantId());

                // 4. 更新租户的状态为激活状态，可以使用了
                this.tenantService.updateTenantActive(tenant.getTenantId());
            } catch (Exception e) {
                log.error("初始化租户出现错误！", e);
                this.tenantInitLogService.updateInitLogError(tenant.getTenantId(), e.getMessage());
            }

            return 0;
        });
    }

    /**
     * 初始化租户库的管理员、机构、角色、权限等信息
     *
     * @author fengshuonan
     * @since 2025/5/4 20:56
     */
    private void persistencePrepareInfo(Tenant tenant, TenantAdminPrepareDTO tenantPrepareInfo, TenantAddRequest tenantAddRequest) {

        // 租户信息转化
        TenantSwitchInfo tenantSwitchInfo = new TenantSwitchInfo();
        tenantSwitchInfo.setTenantId(tenant.getTenantId());
        tenantSwitchInfo.setDataMode(tenant.getDataMode());
        tenantSwitchInfo.setTenantCode(tenant.getTenantCode());

        // 如果是数据库切割模式，需要初始化一个数据库
        if (DataModeTypeEnum.ITEM_2.getCode().equals(tenant.getDataMode())) {
            // 如果是当前数据源
            if (DataSourceTypeEnum.ITEM_1.getCode().equals(tenantAddRequest.getDataSourceType())) {
                dbModeSaasApi.initTenantDb(tenant.getTenantCode(), null);
            }
            // 如果是其他数据源，则需要单独创建一个datasource配置
            else if (DataSourceTypeEnum.ITEM_2.getCode().equals(tenantAddRequest.getDataSourceType())) {
                SaasCustomDataSource saasCustomDataSource = new SaasCustomDataSource(
                        tenantAddRequest.getJdbcClass(), tenantAddRequest.getJdbcAccount(), tenantAddRequest.getJdbcPassword(), tenantAddRequest.getJdbcUrl());
                dbModeSaasApi.initTenantDb(tenant.getTenantCode(), saasCustomDataSource);
            }
        }

        // 切租户，插入一些基础数据
        tenantSwitchApi.changeTenant(tenantSwitchInfo, () -> {
            this.initTenantPure(tenantPrepareInfo);
            return 0;
        });
    }

    /**
     * 往租户数据库中
     *
     * @author fengshuonan
     * @since 2025/5/4 18:07
     */
    private void initTenantPure(TenantAdminPrepareDTO tenantAdminPrepareDTO) {

        // 保存租户的超级用户，租户的根组织机构，租户的职务信息和用户和机构关联
        this.sysUserService.save(tenantAdminPrepareDTO.getTenantAdminUser());
        this.hrOrganizationService.save(tenantAdminPrepareDTO.getTenantHrOrganization());
        this.hrPositionService.save(tenantAdminPrepareDTO.getTenantHrPosition());
        this.sysUserOrgService.save(tenantAdminPrepareDTO.getSysUserOrg());

        // 保存租住的超级角色和用户角色的关联
        this.sysRoleService.save(tenantAdminPrepareDTO.getTenantAdminRole());
        this.sysRoleService.save(tenantAdminPrepareDTO.getTenantBaseRole());
        this.sysUserRoleService.save(tenantAdminPrepareDTO.getAdminUserRole());

        // 保存角色的数据范围
        sysRoleDataScopeService.save(tenantAdminPrepareDTO.getAdminRoleDataScope());
        sysRoleDataScopeService.save(tenantAdminPrepareDTO.getNormalRoleDataScope());

        // 保存租户的功能包关联信息
        MenuAndOptionsDTO tenantRoleMenuAndOptions = tenantAdminPrepareDTO.getTenantRoleMenuAndOptions();

        // 创建角色绑定的菜单和菜单功能，同时，限制角色的权限范围
        if (ObjectUtil.isNotEmpty(tenantRoleMenuAndOptions.getSysRoleMenuList())) {
            this.sysRoleMenuService.saveBatch(tenantRoleMenuAndOptions.getSysRoleMenuList());
        }
        if (ObjectUtil.isNotEmpty(tenantRoleMenuAndOptions.getSysRoleMenuOptionsList())) {
            this.sysRoleMenuOptionsService.saveBatch(tenantRoleMenuAndOptions.getSysRoleMenuOptionsList());
        }
        if (ObjectUtil.isNotEmpty(tenantRoleMenuAndOptions.getRoleLimitList())) {
            this.roleLimitService.saveBatch(tenantRoleMenuAndOptions.getRoleLimitList());
        }
    }

}
