package cn.stylefeng.roses.kernel.sys.modular.role.service.impl;

import cn.hutool.core.collection.ListUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.db.api.DbOperatorApi;
import cn.stylefeng.roses.kernel.sys.api.enums.PermissionNodeTypeEnum;
import cn.stylefeng.roses.kernel.sys.api.pojo.role.request.RoleBindPermissionRequest;
import cn.stylefeng.roses.kernel.sys.modular.menu.service.SysMenuService;
import cn.stylefeng.roses.kernel.sys.modular.role.action.RoleAssignOperateAction;
import cn.stylefeng.roses.kernel.sys.modular.role.action.RoleBindLimitAction;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRoleLimit;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRoleMenu;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRoleMenuOptions;
import cn.stylefeng.roses.kernel.sys.modular.role.enums.RoleLimitTypeEnum;
import cn.stylefeng.roses.kernel.sys.modular.role.service.SysRoleLimitService;
import cn.stylefeng.roses.kernel.sys.modular.role.service.SysRoleMenuOptionsService;
import cn.stylefeng.roses.kernel.sys.modular.role.service.SysRoleMenuService;
import cn.stylefeng.roses.kernel.sys.modular.role.util.AssertAssignUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 角色绑定菜单的相关操作
 *
 * @author fengshuonan
 * @since 2023/9/8 15:31
 */
@Service
public class RoleBindMenuImpl implements RoleAssignOperateAction, RoleBindLimitAction {

    @Resource
    private SysRoleMenuService sysRoleMenuService;

    @Resource
    private SysRoleMenuOptionsService sysRoleMenuOptionsService;

    @Resource
    private SysMenuService sysMenuService;

    @Resource
    private SysRoleLimitService sysRoleLimitService;

    @Resource
    private DbOperatorApi dbOperatorApi;

    @Override
    public PermissionNodeTypeEnum getNodeType() {
        return PermissionNodeTypeEnum.MENU;
    }

    @Override
    public void doOperateAction(RoleBindPermissionRequest roleBindPermissionRequest, Set<Long> roleLimitMenuIdsAndOptionIds) {

        Long roleId = roleBindPermissionRequest.getRoleId();
        Long menuId = roleBindPermissionRequest.getNodeId();

        // 非法操作
        if (ObjectUtil.isNotEmpty(roleLimitMenuIdsAndOptionIds) && !roleLimitMenuIdsAndOptionIds.contains(menuId)) {
            return;
        }

        // 1. 定义需要被删除和操作的菜单集合
        Set<Long> needToOperateMenuIdList = new HashSet<>();
        needToOperateMenuIdList.add(menuId);

        // 2. 获取当前菜单的所有子菜单
        Set<Long> menuSubParentIdList = dbOperatorApi.findSubListByParentId("sys_menu", "menu_pids", "menu_id", menuId);
        if (ObjectUtil.isNotEmpty(menuSubParentIdList)) {
            needToOperateMenuIdList.addAll(menuSubParentIdList);
        }

        // 3. 先取消绑定当前菜单和所有的子菜单
        LambdaQueryWrapper<SysRoleMenu> sysRoleMenuLambdaQueryWrapper = new LambdaQueryWrapper<>();
        sysRoleMenuLambdaQueryWrapper.in(SysRoleMenu::getMenuId, needToOperateMenuIdList);
        sysRoleMenuLambdaQueryWrapper.eq(SysRoleMenu::getRoleId, roleId);
        this.sysRoleMenuService.remove(sysRoleMenuLambdaQueryWrapper);

        // 查询菜单对应的appId，冗余一下appId
        Map<Long, Long> menuAppIdMap = sysMenuService.getMenuAppId(ListUtil.list(false, menuId));
        Long appId = menuAppIdMap.get(menuId);

        // 4. 如果是选中，则执行菜单和角色的绑定，包括对子菜单的绑定
        if (roleBindPermissionRequest.getChecked()) {

            ArrayList<SysRoleMenu> sysRoleMenus = new ArrayList<>();

            for (Long optMenuId : needToOperateMenuIdList) {
                SysRoleMenu sysRoleMenu = new SysRoleMenu();
                sysRoleMenu.setAppId(appId);
                sysRoleMenu.setRoleId(roleId);
                sysRoleMenu.setMenuId(optMenuId);
                sysRoleMenus.add(sysRoleMenu);
            }

            this.sysRoleMenuService.saveBatch(sysRoleMenus);

        }

        // 5. 查询这些菜单下的所有菜单功能
        List<Long> menuOptions = this.sysMenuService.getMenuOptions(needToOperateMenuIdList, roleLimitMenuIdsAndOptionIds);

        // 菜单下没有菜单功能，则直接返回
        if (ObjectUtil.isEmpty(menuOptions)) {
            return;
        }

        // 6. 如果有菜单功能，则执行先删除后添加的逻辑
        // 先删除角色和菜单功能的绑定
        LambdaQueryWrapper<SysRoleMenuOptions> roleMenuOptionsLambdaQueryWrapper = new LambdaQueryWrapper<>();
        roleMenuOptionsLambdaQueryWrapper.eq(SysRoleMenuOptions::getRoleId, roleId);
        roleMenuOptionsLambdaQueryWrapper.in(SysRoleMenuOptions::getMenuOptionId, menuOptions);
        AssertAssignUtil.assertAssign(roleId, roleMenuOptionsLambdaQueryWrapper);
        sysRoleMenuOptionsService.remove(roleMenuOptionsLambdaQueryWrapper);

        // 7. 如果是选中状态，则从新进行这些角色和功能的绑定
        if (roleBindPermissionRequest.getChecked()) {
            ArrayList<SysRoleMenuOptions> sysRoleMenuOptions = new ArrayList<>();
            for (Long menuOptionId : menuOptions) {
                SysRoleMenuOptions roleMenuOptions = new SysRoleMenuOptions();
                roleMenuOptions.setRoleId(roleId);
                roleMenuOptions.setAppId(appId);
                roleMenuOptions.setMenuId(menuId);
                roleMenuOptions.setMenuOptionId(menuOptionId);
                sysRoleMenuOptions.add(roleMenuOptions);
            }
            this.sysRoleMenuOptionsService.saveBatch(sysRoleMenuOptions);
        }
    }

    @Override
    public PermissionNodeTypeEnum getRoleBindLimitNodeType() {
        return this.getNodeType();
    }

    @Override
    public void doRoleBindLimitAction(RoleBindPermissionRequest roleBindPermissionRequest) {

        Long roleId = roleBindPermissionRequest.getRoleId();
        Long menuId = roleBindPermissionRequest.getNodeId();

        // 定义需要绑定或者取消的所有限制资源，角色限制这块，菜单和功能都在一个表
        List<SysRoleLimit> sysRoleLimitTotal = new ArrayList<>();

        // 1. 定义需要被删除和操作的菜单集合
        Set<Long> needToOperateMenuIdList = new HashSet<>();
        needToOperateMenuIdList.add(menuId);

        // 2. 获取当前菜单的所有子菜单
        Set<Long> menuSubParentIdList = dbOperatorApi.findSubListByParentId("sys_menu", "menu_pids", "menu_id", menuId);
        if (ObjectUtil.isNotEmpty(menuSubParentIdList)) {
            needToOperateMenuIdList.addAll(menuSubParentIdList);
        }

        // 3. 先取消绑定，角色对菜单的限制
        LambdaQueryWrapper<SysRoleLimit> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(SysRoleLimit::getRoleId, roleId);
        wrapper.in(SysRoleLimit::getBusinessId, needToOperateMenuIdList);
        this.sysRoleLimitService.remove(wrapper);

        // 4. 如果是选中，则执行角色绑定菜单限制
        if (roleBindPermissionRequest.getChecked()) {
            for (Long optMenuId : needToOperateMenuIdList) {
                SysRoleLimit sysRoleLimit = new SysRoleLimit();
                sysRoleLimit.setRoleId(roleId);
                sysRoleLimit.setLimitType(RoleLimitTypeEnum.MENU.getCode());
                sysRoleLimit.setBusinessId(optMenuId);
                sysRoleLimitTotal.add(sysRoleLimit);
            }
        }

        // 5. 查询菜单下的所有菜单功能
        List<Long> menuOptionsIds = this.sysMenuService.getMenuOptions(needToOperateMenuIdList, null);

        // 菜单下没有菜单功能，则直接返回
        if (ObjectUtil.isEmpty(menuOptionsIds)) {
            this.sysRoleLimitService.saveBatch(sysRoleLimitTotal);
            return;
        }

        // 6. 如果有菜单功能，则执行先删除后添加的逻辑
        // 先删除角色和菜单功能的绑定
        LambdaQueryWrapper<SysRoleLimit> optionWrapper = new LambdaQueryWrapper<>();
        optionWrapper.eq(SysRoleLimit::getRoleId, roleId);
        optionWrapper.in(SysRoleLimit::getBusinessId, menuOptionsIds);
        this.sysRoleLimitService.remove(optionWrapper);

        // 7. 如果是选中，则创建角色对菜单功能的绑定限制
        if (roleBindPermissionRequest.getChecked()) {
            for (Long menuOptionId : menuOptionsIds) {
                SysRoleLimit sysRoleLimit = new SysRoleLimit();
                sysRoleLimit.setRoleId(roleId);
                sysRoleLimit.setLimitType(RoleLimitTypeEnum.MENU_OPTIONS.getCode());
                sysRoleLimit.setBusinessId(menuOptionId);
                sysRoleLimitTotal.add(sysRoleLimit);
            }
        }
        this.sysRoleLimitService.saveBatch(sysRoleLimitTotal);
    }

}
