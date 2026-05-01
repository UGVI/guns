package cn.stylefeng.roses.ent.saas.modular.manager.factory;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.extra.spring.SpringUtil;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.PackageAuthInfo;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto.MenuAndOptionsDTO;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto.TenantAdminPrepareDTO;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantAddRequest;
import cn.stylefeng.roses.kernel.auth.api.password.PasswordStoredEncryptApi;
import cn.stylefeng.roses.kernel.auth.api.pojo.password.SaltedEncryptResult;
import cn.stylefeng.roses.kernel.rule.constants.SymbolConstant;
import cn.stylefeng.roses.kernel.rule.constants.TreeConstants;
import cn.stylefeng.roses.kernel.rule.enums.SexEnum;
import cn.stylefeng.roses.kernel.rule.enums.StatusEnum;
import cn.stylefeng.roses.kernel.rule.enums.YesOrNotEnum;
import cn.stylefeng.roses.kernel.rule.enums.permission.DataScopeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.constants.SaasConstants;
import cn.stylefeng.roses.kernel.sys.api.constants.SysConstants;
import cn.stylefeng.roses.kernel.sys.api.enums.org.OrgTypeEnum;
import cn.stylefeng.roses.kernel.sys.api.enums.role.RoleTypeEnum;
import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.sys.modular.position.entity.HrPosition;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRole;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRoleDataScope;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUser;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUserOrg;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUserRole;
import com.baomidou.mybatisplus.core.toolkit.IdWorker;

import java.math.BigDecimal;

/**
 * 租户相关基本信息创建工厂
 *
 * @author fengshuonan
 * @since 2023/9/7 10:02
 */
public class TenantAdminFactory {

    /**
     * 创建租户的管理员初始化的DTO
     *
     * @author fengshuonan
     * @since 2025/5/4 13:18
     */
    public static TenantAdminPrepareDTO createPrepareInfo(TenantAddRequest tenantAddRequest, Tenant tenant, PackageAuthInfo packageAuthInfo) {

        TenantAdminPrepareDTO tenantAdminPrepareDTO = new TenantAdminPrepareDTO();

        // 1. 创建租户的管理员、公司、职位、用户和公司的关联信息
        SysUser tenantAdminUser = TenantAdminFactory.createTenantAdminUser(tenantAddRequest, tenant.getPassword(), tenant.getPasswordSalt());
        tenantAdminPrepareDTO.setTenantAdminUser(tenantAdminUser);

        HrOrganization tenantHrOrganization = TenantAdminFactory.createTenantHrOrganization(tenantAddRequest);
        tenantAdminPrepareDTO.setTenantHrOrganization(tenantHrOrganization);

        HrPosition tenantPosition = TenantAdminFactory.createTenantPosition();
        tenantAdminPrepareDTO.setTenantHrPosition(tenantPosition);

        SysUserOrg sysUserOrg = TenantAdminFactory.createUserOrgLink(tenantAdminUser, tenantHrOrganization, tenantPosition);
        tenantAdminPrepareDTO.setSysUserOrg(sysUserOrg);

        // 2. 创建租户的两个角色
        SysRole tenantAdminRole = TenantAdminFactory.createTenantRole(tenantAddRequest, tenantHrOrganization);
        tenantAdminPrepareDTO.setTenantAdminRole(tenantAdminRole);

        SysRole baseTenantRole = TenantAdminFactory.createBaseTenantRole(tenantAddRequest, tenantHrOrganization);
        tenantAdminPrepareDTO.setTenantBaseRole(baseTenantRole);

        SysUserRole adminUserRole = TenantAdminFactory.createUserRoleLink(tenantAdminUser, tenantAdminRole);
        tenantAdminPrepareDTO.setAdminUserRole(adminUserRole);

        // 3. 初始化数据范围，否则看不到数据
        SysRoleDataScope adminRoleDataScope = TenantAdminFactory.createAdminRoleDataScope(tenantAdminRole);
        tenantAdminPrepareDTO.setAdminRoleDataScope(adminRoleDataScope);

        SysRoleDataScope normalRoleDataScope = TenantAdminFactory.createNormalRoleDataScope(baseTenantRole);
        tenantAdminPrepareDTO.setNormalRoleDataScope(normalRoleDataScope);

        // 3. 创建租户功能包对应的角色和菜单权限和限制
        MenuAndOptionsDTO tenantMenuAndOptions = TenantLinkFactory.getTenantMenuAndOptions(tenantAdminRole.getRoleId(), packageAuthInfo);
        tenantAdminPrepareDTO.setTenantRoleMenuAndOptions(tenantMenuAndOptions);

        return tenantAdminPrepareDTO;
    }

    /**
     * 创建租户的管理员
     *
     * @author fengshuonan
     * @since 2023/9/7 10:03
     */
    private static SysUser createTenantAdminUser(TenantAddRequest tenantAddRequest, String calculatedPassword, String calculatedSalt) {

        SysUser sysUser = new SysUser();

        // 设置用户id
        sysUser.setUserId(IdWorker.getId());

        // 设置用户密码密码为MD5加盐，【2024年2月22日新增】如果有计算过的密码和盐则不需要单独再计算
        if (ObjectUtil.isNotEmpty(calculatedPassword) && ObjectUtil.isNotEmpty(calculatedSalt)) {
            sysUser.setPassword(calculatedPassword);
            sysUser.setPasswordSalt(calculatedSalt);
        } else {
            PasswordStoredEncryptApi encryptApi = SpringUtil.getBean(PasswordStoredEncryptApi.class);
            SaltedEncryptResult result = encryptApi.encryptWithSalt(tenantAddRequest.getPassword());
            sysUser.setPassword(result.getEncryptPassword());
            sysUser.setPasswordSalt(result.getPasswordSalt());
        }

        // 设置用户名称为：公司名称+管理员
        sysUser.setRealName(tenantAddRequest.getTenantName() + SaasConstants.TENANT_ADMIN_NAME);
        sysUser.setNickName(tenantAddRequest.getTenantName() + SaasConstants.TENANT_ADMIN_NAME);

        // 设置用户账号为租户的邮箱
        sysUser.setAccount(tenantAddRequest.getEmail());
        sysUser.setEmail(tenantAddRequest.getEmail());

        // 设置用户头像为用户上传的租户标识
        sysUser.setAvatar(tenantAddRequest.getTenantLogo());

        // 设置用户性别男
        sysUser.setSex(SexEnum.M.getCode());

        // 设置用户的电话
        sysUser.setPhone(tenantAddRequest.getSafePhone());

        // 设置是否为超级管理员用户
        sysUser.setSuperAdminFlag(YesOrNotEnum.Y.getCode());

        // 设置用户为启用状态
        sysUser.setStatusFlag(StatusEnum.ENABLE.getCode());

        // 设置用户排序为0
        sysUser.setUserSort(new BigDecimal("0"));

        return sysUser;
    }

    /**
     * 创建租户的总公司
     *
     * @author fengshuonan
     * @since 2023/9/7 10:38
     */
    private static HrOrganization createTenantHrOrganization(TenantAddRequest tenantAddRequest) {

        HrOrganization hrOrganization = new HrOrganization();

        // 设置组织id
        hrOrganization.setOrgId(IdWorker.getId());

        // 设置组织机构的父级id信息
        hrOrganization.setOrgParentId(TreeConstants.DEFAULT_PARENT_ID);

        // 设置父级ids
        hrOrganization.setOrgPids(SymbolConstant.LEFT_SQUARE_BRACKETS + TreeConstants.DEFAULT_PARENT_ID + SymbolConstant.RIGHT_SQUARE_BRACKETS + SymbolConstant.COMMA);

        // 设置组织名称为租户的公司名称
        if (ObjectUtil.isNotEmpty(tenantAddRequest.getCompanyName())) {
            hrOrganization.setOrgName(tenantAddRequest.getCompanyName());
        } else {
            hrOrganization.setOrgName(tenantAddRequest.getTenantName());
        }

        // 设置组织机构编码为统一社会信用
        if (ObjectUtil.isNotEmpty(tenantAddRequest.getCompanySocialCode())) {
            hrOrganization.setOrgCode(tenantAddRequest.getCompanySocialCode());
        } else {
            hrOrganization.setOrgCode(tenantAddRequest.getTenantCode());
        }

        // 设置排序为0
        hrOrganization.setOrgSort(new BigDecimal("0"));

        // 设置为启用
        hrOrganization.setStatusFlag(StatusEnum.ENABLE.getCode());

        // 公司类型设置为：公司
        hrOrganization.setOrgType(OrgTypeEnum.COMPANY.getCode());

        // 设置税号
        hrOrganization.setTaxNo(tenantAddRequest.getCompanySocialCode());

        return hrOrganization;
    }

    /**
     * 创建租户职务
     *
     * @author fengshuonan
     * @since 2023/9/7 11:28
     */
    private static HrPosition createTenantPosition() {

        HrPosition hrPosition = new HrPosition();

        // 设置职务id
        hrPosition.setPositionId(IdWorker.getId());

        // 设置职务名称为：员工
        hrPosition.setPositionName(SaasConstants.TENANT_DEFAULT_POSITION_NAME);

        // 设置职务编码为：员工
        hrPosition.setPositionCode(SaasConstants.TENANT_DEFAULT_POSITION_CODE);

        // 设置职务排序为0
        hrPosition.setPositionSort(new BigDecimal("0"));

        // 设置职务状态为启用
        hrPosition.setStatusFlag(StatusEnum.ENABLE.getCode());

        return hrPosition;
    }

    /**
     * 创建租户的组织机构关联信息
     *
     * @author fengshuonan
     * @since 2023/9/7 11:51
     */
    private static SysUserOrg createUserOrgLink(SysUser sysUser, HrOrganization hrOrganization, HrPosition hrPosition) {

        SysUserOrg sysUserOrg = new SysUserOrg();

        sysUserOrg.setUserId(sysUser.getUserId());
        sysUserOrg.setOrgId(hrOrganization.getOrgId());
        sysUserOrg.setPositionId(hrPosition.getPositionId());
        sysUserOrg.setMainFlag(YesOrNotEnum.Y.getCode());

        return sysUserOrg;
    }

    /**
     * 创建租户的角色
     *
     * @author fengshuonan
     * @since 2023/9/7 11:22
     */
    private static SysRole createTenantRole(TenantAddRequest tenantAddRequest, HrOrganization tenantHrOrganization) {

        SysRole sysRole = new SysRole();

        // 设置角色id
        sysRole.setRoleId(IdWorker.getId());

        // 设置角色名称为：租户名称+管理员
        sysRole.setRoleName(tenantAddRequest.getTenantName() + SaasConstants.TENANT_ADMIN_NAME);

        // 设置角色编码为固定值
        sysRole.setRoleCode(SaasConstants.TENANT_ADMIN_ROLE_CODE);

        // 设置角色排序为0
        sysRole.setRoleSort(new BigDecimal("0"));

        // 设置角色状态为启用
        sysRole.setStatusFlag(StatusEnum.ENABLE.getCode());

        // 系统角色标识，系统角色不能被删除
        sysRole.setRoleType(RoleTypeEnum.SYSTEM_ROLE.getCode());
        sysRole.setRoleCompanyId(tenantHrOrganization.getOrgId());

        return sysRole;
    }

    /**
     * 创建租户的基本角色，这个角色的编码为SysConstants.DEFAULT_ROLE_CODE，创建用户时候，会默认将用户赋值这个角色
     *
     * @author fengshuonan
     * @since 2023/9/7 11:22
     */
    private static SysRole createBaseTenantRole(TenantAddRequest tenantAddRequest, HrOrganization tenantHrOrganization) {

        SysRole sysRole = new SysRole();

        // 设置角色id
        sysRole.setRoleId(IdWorker.getId());

        // 设置角色名称为：租户名称+管理员
        sysRole.setRoleName(tenantAddRequest.getTenantName() + SaasConstants.TENANT_BASE_ROLE_NAME);

        // 设置角色编码为固定值
        sysRole.setRoleCode(SysConstants.DEFAULT_ROLE_CODE);

        // 设置角色排序为0
        sysRole.setRoleSort(new BigDecimal("1"));

        // 设置角色状态为启用
        sysRole.setStatusFlag(StatusEnum.ENABLE.getCode());

        // 改为公司类型角色
        sysRole.setRoleType(RoleTypeEnum.SYSTEM_ROLE.getCode());
        sysRole.setRoleCompanyId(tenantHrOrganization.getOrgId());

        return sysRole;
    }

    /**
     * 创建用户角色的关联信息
     *
     * @author fengshuonan
     * @since 2023/9/7 11:54
     */
    private static SysUserRole createUserRoleLink(SysUser sysUser, SysRole sysRole) {

        SysUserRole sysUserRole = new SysUserRole();

        sysUserRole.setUserId(sysUser.getUserId());
        sysUserRole.setRoleId(sysRole.getRoleId());

        return sysUserRole;
    }

    /**
     * 创建租户超级管理员的数据范围，为全部数据
     *
     * @author fengshuonan
     * @since 2025/5/4 21:04
     */
    private static SysRoleDataScope createAdminRoleDataScope(SysRole sysRole) {
        SysRoleDataScope sysRoleDataScope = new SysRoleDataScope();
        sysRoleDataScope.setRoleId(sysRole.getRoleId());
        sysRoleDataScope.setDataScopeType(DataScopeTypeEnum.ALL.getCode());
        return sysRoleDataScope;
    }

    /**
     * 创建租户的普通角色的数据范围，为仅自己
     *
     * @author fengshuonan
     * @since 2025/5/4 21:05
     */
    private static SysRoleDataScope createNormalRoleDataScope(SysRole sysRole) {
        SysRoleDataScope sysRoleDataScope = new SysRoleDataScope();
        sysRoleDataScope.setRoleId(sysRole.getRoleId());
        sysRoleDataScope.setDataScopeType(DataScopeTypeEnum.SELF.getCode());
        return sysRoleDataScope;
    }

}
