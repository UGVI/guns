package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.service.LoginLogService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-24
 */
public class LoginLogControllerTest extends BaseJunit {

    @MockBean
    private LoginLogService loginLogService;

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
        mockMvc.perform( get("/loginLog") )
                .andExpect(handler().handlerType(LoginLogController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {

        given(loginLogService.getLoginLogs(any(Page.class),anyString(),anyString(),anyString())).willReturn(new ArrayList<>());

        mockMvc.perform( get("/loginLog/list") )
                .andExpect(handler().handlerType(LoginLogController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());

    }
}
