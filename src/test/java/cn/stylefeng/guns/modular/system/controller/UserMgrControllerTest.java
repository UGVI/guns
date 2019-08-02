package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.config.properties.GunsProperties;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.User;
import cn.stylefeng.guns.modular.system.model.UserDto;
import cn.stylefeng.guns.modular.system.service.UserService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;
import static org.mockito.Mockito.doNothing;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.multipart;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class UserMgrControllerTest extends BaseJunit {

    @MockBean
    private UserService userService;
    @Autowired
    private GunsProperties gunsProperties;

    private Subject currentUser;

    @Before
    public void setup(){
        // Login
        this.currentUser = ShiroKit.getSubject();
        this.currentUser.login(new UsernamePasswordToken(username, password.toCharArray(), true));
    }

    @After
    public void destory(){
        this.currentUser.logout();
        this.currentUser = null;
    }

    @Test
    public void index() throws Exception {
        mockMvc.perform( get("/mgr"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void addView() throws Exception {
        mockMvc.perform( get("/mgr/user_add"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("addView"))
                .andExpect(status().isOk());
    }

    @Test
    public void roleAssign() throws Exception {
        mockMvc.perform( get("/mgr/role_assign")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("roleAssign"))
                .andExpect(status().isOk());

        // 不完成参数

        mockMvc.perform( get("/mgr/role_assign")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("roleAssign"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void userEdit() throws Exception {
        given(userService.getById(anyLong())).willReturn(new User());

        mockMvc.perform( get("/mgr/user_edit")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("userEdit"))
                .andExpect(status().isOk());

        // 不完成参数

        mockMvc.perform( get("/mgr/user_edit")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("userEdit"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void getUserInfo() throws Exception {
        given(userService.getById(anyLong())).willReturn(new User());
        Mockito.doNothing().when(userService).assertAuth(anyLong());

        mockMvc.perform( get("/mgr/getUserInfo")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("getUserInfo"))
                .andExpect(status().isOk());

        // 不完成参数

        mockMvc.perform( get("/mgr/getUserInfo")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("getUserInfo"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void changePwd() throws Exception {
        Mockito.doNothing().when(userService).changePwd(anyString(), anyString());

        mockMvc.perform( get("/mgr/changePwd")
                .param("oldPassword","1")
                .param("newPassword","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("changePwd"))
                .andExpect(status().isOk());

        // 不完成参数

        mockMvc.perform( get("/mgr/changePwd")
                .param("oldPassword","1")
                .param("newPassword",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("changePwd"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void list() throws Exception {
        given(userService.selectUsers(any(),anyString(),anyString(),anyString(),anyLong())).willReturn(new Page());

        mockMvc.perform( get("/mgr/list"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());
    }

    @Test
    public void add() throws Exception {
        Mockito.doNothing().when(userService).addUser(any(UserDto.class));

        mockMvc.perform( get("/mgr/add")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());
    }

    @Test
    public void edit() throws Exception {

        doNothing().when(userService).editUser(any(UserDto.class));

        mockMvc.perform( get("/mgr/edit")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("edit"))
                .andExpect(status().isOk());

    }

    @Test
    public void delete() throws Exception {
        Mockito.doNothing().when(userService).deleteUser(anyLong());

        mockMvc.perform( get("/mgr/delete")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("delete"))
                .andExpect(status().isOk());

        // 不完整参数

        mockMvc.perform( get("/mgr/delete")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("delete"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void view() throws Exception {
        Mockito.doNothing().when(userService).assertAuth(anyLong());
        given(userService.getById(anyLong())).willReturn(new User());

        mockMvc.perform( get("/mgr/view/1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().isOk());

        // 不完整参数

        mockMvc.perform( get("/mgr/view/ "))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("view"))
                .andExpect(status().is5xxServerError());

    }

    @Test
    public void reset() throws Exception {
        Mockito.doNothing().when(userService).assertAuth(anyLong());
        User user = new User();
        user.setSalt("12322");
        given(userService.getById(anyLong())).willReturn(user);
        given(userService.updateById(any(User.class))).willReturn(true);

        mockMvc.perform( get("/mgr/reset")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("reset"))
                .andExpect(status().isOk());

        // 不完整参数

        mockMvc.perform( get("/mgr/reset")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("reset"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void freeze() throws Exception {
        Mockito.doNothing().when(userService).assertAuth(anyLong());
        given(userService.setStatus(anyLong(), anyString())).willReturn(0);

        mockMvc.perform( get("/mgr/freeze")
                .param("userId","2"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("freeze"))
                .andExpect(status().isOk());

        // 参数不完整

        mockMvc.perform( get("/mgr/freeze")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("freeze"))
                .andExpect(status().is5xxServerError());

        // 管理员不能冻结

        mockMvc.perform( get("/mgr/freeze")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("freeze"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void unfreeze() throws Exception {
        Mockito.doNothing().when(userService).assertAuth(anyLong());
        given(userService.setStatus(anyLong(), anyString())).willReturn(0);

        mockMvc.perform( get("/mgr/unfreeze")
                .param("userId","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("unfreeze"))
                .andExpect(status().isOk());

        // 参数不完整

        mockMvc.perform( get("/mgr/unfreeze")
                .param("userId",""))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("unfreeze"))
                .andExpect(status().is5xxServerError());

    }

    @Test
    public void setRole() throws Exception {
        Mockito.doNothing().when(userService).assertAuth(anyLong());
        given(userService.setRoles(anyLong(), anyString())).willReturn(0);

        mockMvc.perform( get("/mgr/setRole")
                .param("userId","2")
                .param("roleIds","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("setRole"))
                .andExpect(status().isOk());

        // 参数不完整

        mockMvc.perform( get("/mgr/setRole")
                .param("userId","")
                .param("roleIds","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("setRole"))
                .andExpect(status().is5xxServerError());

        // 管理员不能分配

        mockMvc.perform( get("/mgr/setRole")
                .param("userId","1")
                .param("roleIds","1"))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("setRole"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void upload() throws Exception {
        gunsProperties.setFileUploadPath(System.getProperty("user.dir"));

        mockMvc.perform( multipart("/mgr/upload").file("file","HelloWorld!".getBytes()))
                .andExpect(handler().handlerType(UserMgrController.class))
                .andExpect(handler().methodName("upload"))
                .andExpect(status().isOk());
    }
}
