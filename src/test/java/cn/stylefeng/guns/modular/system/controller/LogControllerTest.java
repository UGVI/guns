package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.OperationLog;
import cn.stylefeng.guns.modular.system.service.OperationLogService;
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
public class LogControllerTest extends BaseJunit {

    private Subject currentUser;

    @MockBean
    private OperationLogService operationLogService;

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
        mockMvc.perform( get("/log") )
                .andExpect(handler().handlerType(LogController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {

        given(operationLogService.getOperationLogs(any(Page.class),anyString(),anyString(),anyString(),anyString()))
                .willReturn(new ArrayList<>());

        mockMvc.perform( get("/log/list") )
                .andExpect(handler().handlerType(LogController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());
    }

    @Test
    public void detail() throws Exception {

        given(operationLogService.getById(1L))
                .willReturn(new OperationLog());

        mockMvc.perform( get("/log/detail/1") )
                .andExpect(handler().handlerType(LogController.class))
                .andExpect(handler().methodName("detail"))
                .andExpect(status().isOk());
    }
}
