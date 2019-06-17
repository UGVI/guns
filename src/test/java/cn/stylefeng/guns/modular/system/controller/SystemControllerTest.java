package cn.stylefeng.guns.modular.system.controller;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.User;
import cn.stylefeng.guns.modular.system.service.FileInfoService;
import cn.stylefeng.guns.modular.system.service.UserService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class SystemControllerTest extends BaseJunit {

    @MockBean
    private UserService userService;

    @MockBean
    private FileInfoService fileInfoService;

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
    public void console() throws Exception {
        mockMvc.perform( get("/system/welcome"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("welcome"))
                .andExpect(status().isOk());
    }

    @Test
    public void theme() throws Exception {
        mockMvc.perform( get("/system/theme"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("theme"))
                .andExpect(status().isOk());
    }

    @Test
    public void chPwd() throws Exception {
        mockMvc.perform( get("/system/user_chpwd"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("chPwd"))
                .andExpect(status().isOk());
    }

    @Test
    public void message() throws Exception {
        mockMvc.perform( get("/system/message"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("message"))
                .andExpect(status().isOk());
    }

    @Test
    public void userInfo() throws Exception {
        given(userService.getById(anyLong())).willReturn(new User());

        mockMvc.perform( get("/system/user_info"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("userInfo"))
                .andExpect(status().isOk());
    }

    @Test
    public void deptTreeList() throws Exception {
        mockMvc.perform( get("/system/commonTree")
                .param("formName","1")
                .param("formId","1")
                .param("treeUrl","1"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("deptTreeList"))
                .andExpect(status().isOk());

        // 数据不完整

        mockMvc.perform( get("/system/commonTree")
                .param("formName","1")
                .param("formId","1")
                .param("treeUrl",""))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("deptTreeList"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void uploadAvatar() throws Exception {
        Mockito.doNothing().when(fileInfoService).uploadAvatar(anyString());

        mockMvc.perform( get("/system/uploadAvatar")
                .param("avatar","1"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("uploadAvatar"))
                .andExpect(status().isOk());

        // 数据不完整

        mockMvc.perform( get("/system/uploadAvatar")
                .param("avatar",""))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("uploadAvatar"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void previewAvatar() throws Exception {
        given(userService.getById(anyLong())).willReturn(new User());
        given(fileInfoService.getById(anyString())).willReturn(null);

        mockMvc.perform( get("/system/previewAvatar"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("previewAvatar"))
                .andExpect(status().isOk());
    }

    @Test
    public void getUserInfo() throws Exception {
        User user = new User();
        user.setRoleId("1");
        user.setDeptId(1L);
        given(userService.getById(anyLong())).willReturn(user);


        mockMvc.perform( get("/system/currentUserInfo"))
                .andExpect(handler().handlerType(SystemController.class))
                .andExpect(handler().methodName("getUserInfo"))
                .andExpect(status().isOk());
    }

}
