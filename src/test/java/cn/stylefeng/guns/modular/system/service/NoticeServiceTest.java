package cn.stylefeng.guns.modular.system.service;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.mapper.NoticeMapper;
import org.junit.Test;
import org.mockito.BDDMockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class NoticeServiceTest extends BaseJunit {

    @MockBean
    private NoticeMapper noticeMapper;

    @Autowired
    private NoticeService noticeService;

    @Test
    public void list(){
        BDDMockito.given(noticeMapper.list(any(), anyString()))
                .willReturn(new Page<>());

        noticeService.list("");
    }

}
