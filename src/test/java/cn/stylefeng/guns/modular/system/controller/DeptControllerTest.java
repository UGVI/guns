package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.Dept;
import cn.stylefeng.guns.modular.system.service.DeptService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.ArgumentMatchers;
import org.mockito.Mockito;
import org.mybatis.spring.annotation.MapperScan;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;


/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-17
 */
public class DeptControllerTest extends BaseJunit {


    private Subject currentUser;

    @MockBean
    private DeptService deptService;

    @Before
    public void setup(){
        // Login
        this.currentUser = ShiroKit.getSubject();
        this.currentUser.login(new UsernamePasswordToken(username, password.toCharArray(), true));
    }

    @After
    public void destory(){
        this.currentUser.logout();
    }

    @Test
    public void index() throws Exception {
        mockMvc.perform( get("/dept") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void deptAdd() throws Exception {
        mockMvc.perform( get("/dept/dept_add") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("deptAdd"))
                .andExpect(status().isOk());
    }

    @Test
    public void deptUpdate() throws Exception {

        given(deptService.getById(1)).willReturn(new Dept());


        // 正常传参检查

        mockMvc.perform( get("/dept/dept_update").param("deptId","1") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("deptUpdate"))
                .andExpect(status().isOk());

        mockMvc.perform( get("/dept/dept_update").param("deptId","") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("deptUpdate"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void tree() throws Exception {

        given(deptService.tree()).willReturn(new ArrayList<>());

        mockMvc.perform( get("/dept/tree") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("tree"))
                .andExpect(status().isOk());
    }

    @Test
    public void treeview() throws Exception {

        given(deptService.treeviewNodes()).willReturn(new ArrayList<>());

        mockMvc.perform( get("/dept/treeview") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("treeview"))
                .andExpect(status().isOk());
    }

    @Test
    public void add() throws Exception {

        Mockito.doNothing().when(deptService).addDept(any());

        mockMvc.perform( get("/dept/add").param("deptId","1") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {

        given(deptService.list(ArgumentMatchers.any(), ArgumentMatchers.any())).willReturn(new Page<>());

        mockMvc.perform( get("/dept/list").param("deptId","1").param("condition","a") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());
    }

    @Test
    public void detail() throws Exception {

        given(deptService.getById(ArgumentMatchers.any())).willReturn(new Dept());

        mockMvc.perform( get("/dept/detail/1") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("detail"))
                .andExpect(status().isOk());
    }

    @Test
    public void update() throws Exception {

        Mockito.doNothing().when(deptService).editDept(any());

        mockMvc.perform( get("/dept/update") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("update"))
                .andExpect(status().isOk());
    }

    @Test
    public void delete() throws Exception {

        Mockito.doNothing().when(deptService).deleteDept(any());

        mockMvc.perform( get("/dept/delete").param("deptId","1") )
                .andExpect(handler().handlerType(DeptController.class))
                .andExpect(handler().methodName("delete"))
                .andExpect(status().isOk());
    }
}
