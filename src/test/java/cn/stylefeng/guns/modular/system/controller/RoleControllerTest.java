package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.Role;
import cn.stylefeng.guns.modular.system.entity.User;
import cn.stylefeng.guns.modular.system.model.RoleDto;
import cn.stylefeng.guns.modular.system.service.RoleService;
import cn.stylefeng.guns.modular.system.service.UserService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class RoleControllerTest extends BaseJunit {

    @MockBean
    private RoleService roleService;
    @MockBean
    private UserService userService;

    private Subject currentUser;

    @Before
    public void setup(){
        // Login
        this.currentUser = ShiroKit.getSubject();
        this.currentUser.login(new UsernamePasswordToken(username, password.toCharArray()));
    }

    @After
    public void destory(){
        this.currentUser.logout();
    }

    @Test
    public void index() throws Exception {
        mockMvc.perform( get("/role"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void roleAdd() throws Exception {
        mockMvc.perform( get("/role/role_add"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleAdd"))
                .andExpect(status().isOk());
    }

    @Test
    public void roleEdit() throws Exception {
        given(roleService.getById(anyLong())).willReturn(new Role());

        mockMvc.perform( get("/role/role_edit")
                .param("roleId","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleEdit"))
                .andExpect(status().isOk());

        // 参数异常

        mockMvc.perform( get("/role/role_edit")
                .param("roleId",""))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleEdit"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void roleAssign() throws Exception {
        mockMvc.perform( get("/role/role_assign/1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleAssign"))
                .andExpect(status().isOk());

        // 参数异常

        mockMvc.perform( get("/role/role_assign/ "))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleAssign"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void list() throws Exception {
        given(roleService.selectRoles(anyString())).willReturn(new Page<>());

        mockMvc.perform( get("/role/list").param("roleName","roleName"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());

    }

    @Test
    public void add() throws Exception {
        Mockito.doNothing().when(roleService).addRole(any(Role.class));

        mockMvc.perform( get("/role/add").param("roleId","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());
    }

    @Test
    public void edit() throws Exception {
        Mockito.doNothing().when(roleService).editRole(any(RoleDto.class));

        mockMvc.perform( get("/role/edit").param("roleId","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("edit"))
                .andExpect(status().isOk());
    }

    @Test
    public void remove() throws Exception {
        Mockito.doNothing().when(roleService).delRoleById(anyLong());

        mockMvc.perform( get("/role/remove").param("roleId","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("remove"))
                .andExpect(status().isOk());

    }

    @Test
    public void view() throws Exception {

        Role role = new Role();
        role.setPid(1L);
        given(roleService.getById(anyLong())).willReturn(role);

        mockMvc.perform( get("/role/view/1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().isOk());

        // 不正常的参数

        mockMvc.perform( get("/role/view/ "))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void setAuthority() throws Exception {
        Mockito.doNothing().when(roleService).setAuthority(anyLong(),anyString());

        mockMvc.perform( get("/role/setAuthority")
                .param("roleId","1")
                .param("ids","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("setAuthority"))
                .andExpect(status().isOk());

        // 不正常的参数

        mockMvc.perform( get("/role/setAuthority")
                .param("roleId","")
                .param("ids","1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("setAuthority"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void roleTreeList() throws Exception {
        given(roleService.roleTreeList()).willReturn(new ArrayList<>());

        mockMvc.perform( get("/role/roleTreeList"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleTreeList"))
                .andExpect(status().isOk());

    }

    @Test
    public void roleTreeListByUserId() throws Exception {
        given(userService.getById(anyLong())).willReturn(new User());
        given(roleService.roleTreeList()).willReturn(new ArrayList<>());
        given(roleService.roleTreeListByRoleId(any())).willReturn(new ArrayList<>());

        mockMvc.perform( get("/role/roleTreeListByUserId/1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleTreeListByUserId"))
                .andExpect(status().isOk());

        User user = new User();
        user.setRoleId("1");
        given(userService.getById(anyLong())).willReturn(user);

        mockMvc.perform( get("/role/roleTreeListByUserId/1"))
                .andExpect(handler().handlerType(RoleController.class))
                .andExpect(handler().methodName("roleTreeListByUserId"))
                .andExpect(status().isOk());

    }
}
