package cn.stylefeng.guns.modular.system.controller;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.service.UserService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.springframework.boot.test.mock.mockito.MockBean;

import javax.servlet.http.Cookie;
import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.anyList;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class LoginControllerTest extends BaseJunit {

    @MockBean
    private UserService userService;

    private Subject currentUser;

    @Before
    public void setup(){
        // Login
        this.currentUser = ShiroKit.getSubject();
        this.currentUser.login(new UsernamePasswordToken(this.username, password.toCharArray(), true));
    }

    @After
    public void destory(){
        this.currentUser.logout();
        this.currentUser = null;
    }

    @Test
    public void index() throws Exception {

        given(userService.getUserMenuNodes(anyList()))
                .willReturn(new ArrayList<>());

        mockMvc.perform( get("/") )
                .andDo(res -> System.out.println(res.getResponse().getContentAsString()))
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void indexLogin() throws Exception {
        this.destory();

        // Login
        this.currentUser = ShiroKit.getSubject();
        this.currentUser.login(new UsernamePasswordToken(this.guestName, password.toCharArray(), true));

        given(userService.getUserMenuNodes(anyList()))
                .willReturn(new ArrayList<>());

        mockMvc.perform( get("/") )
                .andDo(res -> System.out.println(res.getResponse().getContentAsString()))
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().is4xxClientError());

        this.setup();
    }

    @Test
    public void login() throws Exception {
        mockMvc.perform( get("/login") )
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("login"))
                .andExpect(status().is3xxRedirection());
    }

    @Test
    public void loginError() throws Exception {

        this.destory();

        mockMvc.perform( get("/login") )
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("login"))
                .andExpect(status().isOk());

        this.setup();
    }

    @Test
    public void loginVali() throws Exception {

        // 登录成功

        mockMvc.perform( post("/login").param("username",this.username).param("password",this.password) )
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("loginVali"))
                .andExpect(status().is3xxRedirection());

        // 登录失败

        mockMvc.perform( post("/login").param("username",this.username).param("password","123")  )
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("loginVali"))
                .andExpect(status().is4xxClientError());

        // 记住登录

        mockMvc.perform( post("/login").param("username",this.username).param("password",this.password).param("remember","on")  )
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("loginVali"))
                .andExpect(status().is3xxRedirection());

    }

    @Test
    public void logOut() throws Exception {

        // 有cookie的情况

        mockMvc.perform( get("/logout").cookie(new Cookie("name","value")))
                .andExpect(handler().handlerType(LoginController.class))
                .andExpect(handler().methodName("logOut"))
                .andExpect(status().is3xxRedirection());

    }


}
