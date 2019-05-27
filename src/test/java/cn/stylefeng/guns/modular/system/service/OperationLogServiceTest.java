package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.mapper.OperationLogMapper;
import org.junit.Test;
import org.mockito.BDDMockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class OperationLogServiceTest extends BaseJunit {

    @MockBean
    private OperationLogMapper operationLogMapper;

    @Autowired
    private OperationLogService operationLogService;

    @Test
    public void getOperationLogs(){
        BDDMockito.given(operationLogMapper.getOperationLogs(any(),anyString(),anyString(),anyString(),anyString()))
                .willReturn(new ArrayList<>());

        operationLogService.getOperationLogs(null, "","","","");
    }

}
