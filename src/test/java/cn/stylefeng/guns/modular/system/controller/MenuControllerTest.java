package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.Menu;
import cn.stylefeng.guns.modular.system.model.MenuDto;
import cn.stylefeng.guns.modular.system.service.MenuService;
import cn.stylefeng.guns.modular.system.service.UserService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;
import java.util.Collections;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class MenuControllerTest extends BaseJunit {

    @MockBean
    private MenuService menuService;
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
        mockMvc.perform( get("/menu"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void menuAdd() throws Exception {
        mockMvc.perform( get("/menu/menu_add"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuAdd"))
                .andExpect(status().isOk());
    }

    @Test
    public void menuEdit() throws Exception {

        given(menuService.getById(anyLong())).willReturn(new Menu());

        mockMvc.perform( get("/menu/menu_edit").param("menuId","1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuEdit"))
                .andExpect(status().isOk());

        // 测试不传参

        mockMvc.perform( get("/menu/menu_edit").param("menuId",""))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuEdit"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void edit() throws Exception {
        Mockito.doNothing().when(menuService).updateMenu(any(MenuDto.class));
        Mockito.doNothing().when(userService).refreshCurrentUser();

        mockMvc.perform( get("/menu/edit").param("menuId","1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("edit"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {

        given(menuService.selectMenus(anyString(),anyString(),anyLong())).willReturn(new Page<>());

        mockMvc.perform( get("/menu/list"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());

    }

    @Test
    public void listTree() throws Exception {
        given(menuService.selectMenuTree(anyString(),anyString())).willReturn(new ArrayList<>());

        mockMvc.perform( get("/menu/listTree"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("listTree"))
                .andExpect(status().isOk());
    }

    @Test
    public void add() throws Exception {
        Mockito.doNothing().when(menuService).addMenu(any(MenuDto.class));

        mockMvc.perform( get("/menu/add"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());
    }

    @Test
    public void remove() throws Exception {
        Mockito.doNothing().when(menuService).delMenuContainSubMenus(anyLong());

        mockMvc.perform( get("/menu/remove").param("menuId","1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("remove"))
                .andExpect(status().isOk());

        // 参数不对的

        mockMvc.perform( get("/menu/remove").param("menuId",""))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("remove"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void view() throws Exception {

        given(menuService.getById(anyLong())).willReturn(new Menu());

        mockMvc.perform( get("/menu/view/1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().isOk());

        // 参数不对的

        mockMvc.perform( get("/menu/view/ "))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void getMenuInfo() throws Exception {
        given(menuService.getById(anyLong())).willReturn(new Menu());

        mockMvc.perform( get("/menu/getMenuInfo").param("menuId","1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("getMenuInfo"))
                .andExpect(status().isOk());

        // 参数不对的

        mockMvc.perform( get("/menu/getMenuInfo").param("menuId",""))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("getMenuInfo"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void menuTreeList() throws Exception {

        given(menuService.menuTreeList()).willReturn(null);

        mockMvc.perform( get("/menu/menuTreeList"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuTreeList"))
                .andExpect(status().isOk());
    }

    @Test
    public void selectMenuTreeList() throws Exception {
        given(menuService.menuTreeList()).willReturn(new ArrayList<>());

        mockMvc.perform( get("/menu/selectMenuTreeList"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("selectMenuTreeList"))
                .andExpect(status().isOk());
    }

    @Test
    public void menuTreeListByRoleId() throws Exception {

        given(menuService.menuTreeList()).willReturn(new ArrayList<>());
        given(menuService.menuTreeListByMenuIds(anyList())).willReturn(new ArrayList<>());

        given(menuService.getMenuIdsByRoleId(anyLong())).willReturn(new ArrayList<>());

        mockMvc.perform( get("/menu/menuTreeListByRoleId/1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuTreeListByRoleId"))
                .andExpect(status().isOk());

        given(menuService.getMenuIdsByRoleId(anyLong())).willReturn(Collections.singletonList(1L));

        mockMvc.perform( get("/menu/menuTreeListByRoleId/1"))
                .andExpect(handler().handlerType(MenuController.class))
                .andExpect(handler().methodName("menuTreeListByRoleId"))
                .andExpect(status().isOk());

    }

}
