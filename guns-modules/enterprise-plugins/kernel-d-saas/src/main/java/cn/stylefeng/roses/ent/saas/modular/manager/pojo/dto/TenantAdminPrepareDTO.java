package cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto;

import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.sys.modular.position.entity.HrPosition;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRole;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRoleDataScope;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUser;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUserOrg;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUserRole;
import lombok.Data;

/**
 * 租户的超级管理员初始化的DTO
 * <p>
 * 用在初始化租户用户、角色、权限等信息的时候使用
 *
 * @author fengshuonan
 * @since 2025/5/4 13:01
 */
@Data
public class TenantAdminPrepareDTO {

    //-------------------------------租户的管理员、公司、职位、用户和公司的关联信息-------------------------------

    /**
     * 租户的超级管理员
     */
    private SysUser tenantAdminUser;

    /**
     * 租户超级管理员所在的公司
     */
    private HrOrganization tenantHrOrganization;

    /**
     * 租户的默认职位
     */
    private HrPosition tenantHrPosition;

    /**
     * 用户关联公司的信息
     */
    private SysUserOrg sysUserOrg;

    //-------------------------------租户有两个角色，一个是admin角色，一个是普通用户角色-------------------------------

    /**
     * 租户的超级管理员角色
     */
    private SysRole tenantAdminRole;

    /**
     * 租户的基本角色，这个角色的编码为SysConstants.DEFAULT_ROLE_CODE，创建用户时候，会默认将用户赋值这个角色
     */
    private SysRole tenantBaseRole;

    /**
     * 租户的超级管理员用户和角色的关联
     */
    private SysUserRole adminUserRole;

    //-------------------------------两个角色的数据范围-------------------------------

    /**
     * 租户的admin角色的数据范围
     */
    private SysRoleDataScope adminRoleDataScope;

    /**
     * 租户的普通角色的数据范围
     */
    private SysRoleDataScope normalRoleDataScope;

    //-------------------------------租户分配了功能包后，要进行功能包转化为角色菜单、角色功能、角色限制的配置-------------------------------

    /**
     * 租户角色所拥有的权限集合
     */
    private MenuAndOptionsDTO tenantRoleMenuAndOptions;

}
