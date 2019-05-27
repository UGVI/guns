package cn.stylefeng.guns.modular.system.controller;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.service.DictService;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.After;
import org.junit.Before;
import org.junit.Test;
import org.mockito.Mockito;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.BDDMockito.given;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.handler;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * 字典控制器测试用例
 *
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-17
 */
public class DictControllerTest extends BaseJunit {

    @MockBean
    private DictService dictService;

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
        mockMvc.perform( get("/dict") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("index"))
                .andExpect(status().isOk());
    }

    @Test
    public void deptAddType() throws Exception {
        mockMvc.perform( get("/dict/dict_add_type") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("deptAddType"))
                .andExpect(status().isOk());
    }

    @Test
    public void deptAddItem() throws Exception {
        mockMvc.perform( get("/dict/dict_add_item").param("dictId","1") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("deptAddItem"))
                .andExpect(status().isOk());
    }

    @Test
    public void add() throws Exception {

        Mockito.doNothing().when(dictService).addDict(any());

        mockMvc.perform( get("/dict/add").param("name","testName") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("add"))
                .andExpect(status().isOk());
    }

    @Test
    public void list() throws Exception {

        given(dictService.list(anyString())).willReturn(new Page<>());

        mockMvc.perform( get("/dict/list").param("condition","test") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("list"))
                .andExpect(status().isOk());
    }

    @Test
    public void delete() throws Exception {

        Mockito.doNothing().when(dictService).delteDict(any());

        mockMvc.perform( get("/dict/delete").param("dictId","1") )
                .andExpect(handler().handlerType(DictController.class))
                .andExpect(handler().methodName("delete"))
                .andExpect(status().isOk());
    }

}
