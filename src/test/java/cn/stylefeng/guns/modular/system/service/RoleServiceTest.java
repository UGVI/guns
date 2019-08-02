package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.RequestEmptyException;
import cn.stylefeng.roses.kernel.model.exception.ServiceException;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.Role;
import cn.stylefeng.guns.modular.system.mapper.RelationMapper;
import cn.stylefeng.guns.modular.system.mapper.RoleMapper;
import cn.stylefeng.guns.modular.system.model.RoleDto;
import org.junit.Test;
import org.mockito.BDDMockito;
import org.mockito.Mockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.*;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class RoleServiceTest extends BaseJunit {

    @Autowired
    private RoleService roleService;

    @MockBean
    private RoleMapper roleMapper;

    @MockBean
    private RelationMapper relationMapper;

    @MockBean
    private UserService userService;

    private Role getRole() {
        Role role = new Role();
        role.setName("test");
        role.setPid(1L);
        role.setDescription("test");
        return role;
    }

    private RoleDto getRoleDto() {
        RoleDto role = new RoleDto();
        role.setName("test");
        role.setPid(1L);
        role.setDescription("test");
        role.setRoleId(1L);
        return role;
    }

    @Test(expected = RequestEmptyException.class)
    public void addRole(){
        BDDMockito.given(roleMapper.insert(any())).willReturn(1);

        roleService.addRole(null);
    }

    @Test
    public void addRole2(){
        Role role = getRole();

        BDDMockito.given(roleMapper.insert(any())).willReturn(1);

        roleService.addRole(role);
    }

    @Test
    public void editRole(){
        RoleDto roleDto = getRoleDto();
        Role role = getRole();

        BDDMockito.given(roleMapper.selectById(anyLong())).willReturn(role);
        BDDMockito.given(roleMapper.updateById(any())).willReturn(1);

        roleService.editRole(roleDto);
    }

    @Test(expected = RequestEmptyException.class)
    public void editRoleException(){
        RoleDto roleDto = getRoleDto();
        roleDto.setName(null);
        Role role = getRole();

        BDDMockito.given(roleMapper.selectById(anyLong())).willReturn(role);
        BDDMockito.given(roleMapper.updateById(any())).willReturn(1);

        roleService.editRole(roleDto);
    }

    @Test
    public void setAuthority(){

        BDDMockito.given(roleMapper.deleteRolesById(anyLong())).willReturn(1);
        BDDMockito.given(relationMapper.insert(any())).willReturn(1);
        Mockito.doNothing().when(userService).refreshCurrentUser();

        roleService.setAuthority(1L, "1");

    }

    @Test
    public void delRoleById(){
        BDDMockito.given(roleMapper.deleteRolesById(anyLong())).willReturn(1);
        BDDMockito.given(roleMapper.deleteById(anyLong())).willReturn(1);

        roleService.delRoleById(2L);
    }

    @Test(expected = ServiceException.class)
    public void delRoleByIdException(){
        BDDMockito.given(roleMapper.deleteRolesById(anyLong())).willReturn(1);
        BDDMockito.given(roleMapper.deleteById(anyLong())).willReturn(1);

        roleService.delRoleById(null);
    }

    @Test(expected = ServiceException.class)
    public void delRoleByIdException2(){
        BDDMockito.given(roleMapper.deleteRolesById(anyLong())).willReturn(1);
        BDDMockito.given(roleMapper.deleteById(anyLong())).willReturn(1);

        roleService.delRoleById(1L);
    }

    @Test
    public void selectRoles(){
        BDDMockito.given(roleMapper.selectRoles(any(), anyString())).willReturn(new Page<>());

        roleService.selectRoles("test");
    }

    @Test
    public void deleteRolesById(){
        BDDMockito.given(roleMapper.deleteRolesById(anyLong())).willReturn(1);

        roleService.deleteRolesById(1L);
    }

    @Test
    public void roleTreeList(){
        BDDMockito.given(roleMapper.roleTreeList()).willReturn(new ArrayList<>());

        roleService.roleTreeList();
    }

    @Test
    public void roleTreeListByRoleId(){

        BDDMockito.given(roleMapper.roleTreeListByRoleId(any())).willReturn(new ArrayList<>());

        roleService.roleTreeListByRoleId(null);

    }


}
