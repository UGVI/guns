package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.Notice;
import cn.stylefeng.guns.modular.system.service.NoticeService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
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
public class NoticeControllerTest extends BaseJunit {

    @MockBean
    private NoticeService noticeService;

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
        mockMvc.perform( get("/notice"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void noticeAdd() throws Exception {
        mockMvc.perform( get("/notice/notice_add"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("noticeAdd"))
                .andExpect(status().isOk());
    }

    @Test
    public void noticeUpdate() throws Exception {
        given(noticeService.getById(anyLong())).willReturn(new Notice());

        mockMvc.perform( get("/notice/notice_update/1"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("noticeUpdate"))
                .andExpect(status().isOk());
    }

    @Test
    public void hello() throws Exception {
        given(noticeService.list()).willReturn(new ArrayList<>());

        mockMvc.perform( get("/notice/hello"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("hello"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {
        given(noticeService.list(anyString())).willReturn(new Page<>());

        mockMvc.perform( get("/notice/list"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());
    }

    @Test
    public void add() throws Exception {
        given(noticeService.save(any(Notice.class))).willReturn(true);

        mockMvc.perform( get("/notice/add")
                .param("noticeId","1")
                .param("title","title")
                .param("content","content"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());

        // 测试不完整参数

        mockMvc.perform( get("/notice/add")
                .param("noticeId","1")
                .param("title","title"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().is5xxServerError());
    }

    @Test
    public void delete() throws Exception {
        given(noticeService.removeById(anyLong())).willReturn(true);

        mockMvc.perform( get("/notice/delete")
                .param("noticeId","1"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("delete"))
                .andExpect(status().isOk());
    }

    @Test
    public void update() throws Exception {
        given(noticeService.getById(anyLong())).willReturn(new Notice());
        given(noticeService.updateById(any(Notice.class))).willReturn(true);

        mockMvc.perform( get("/notice/update")
                .param("noticeId","1")
                .param("title","title")
                .param("content","content"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("update"))
                .andExpect(status().isOk());

        // 不完整参数

        mockMvc.perform( get("/notice/update")
                .param("noticeId","1")
                .param("title","title"))
                .andExpect(handler().handlerType(NoticeController.class))
                .andExpect(handler().methodName("update"))
                .andExpect(status().is5xxServerError());

    }
}
