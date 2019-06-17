package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.mapper.LoginLogMapper;
import org.junit.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.BDDMockito.given;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class LoginLogServiceTest extends BaseJunit {
    @Autowired
    private LoginLogService loginLogService;

    @MockBean
    private LoginLogMapper loginLogMapper;

    @Test
    public void getLoginLogs(){
       given(loginLogMapper.getLoginLogs(any(), anyString(), anyString(), anyString()))
               .willReturn(new ArrayList<>());

        loginLogService.getLoginLogs(null,"","","");
    }
}
