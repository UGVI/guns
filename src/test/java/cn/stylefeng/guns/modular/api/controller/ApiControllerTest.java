package cn.stylefeng.guns.modular.api.controller;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.api.ApiController;
import org.junit.Test;

import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-17
 */
public class ApiControllerTest extends BaseJunit {

    @Test
    public void auth() throws Exception {
        mockMvc.perform( post("/gunsApi/auth?username="+username+"&password="+password).servletPath("/gunsApi/auth") )
                .andDo(mvcResult -> System.out.println(mvcResult.getResponse().getContentAsString()))
                .andExpect(handler().handlerType(ApiController.class))
                .andExpect(handler().methodName("auth"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.token").exists());
    }
}
