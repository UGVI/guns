package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.ServiceException;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.Dict;
import cn.stylefeng.guns.modular.system.mapper.DictMapper;
import cn.stylefeng.guns.modular.system.model.DictDto;
import org.junit.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class DictServiceTest extends BaseJunit {

    @MockBean
    private DictMapper dictMapper;
    @Autowired
    private DictService dictService;

    private DictDto getDictDto() {
        DictDto dictDto = new DictDto();
        dictDto.setCode("1");
        dictDto.setName("123");
        return dictDto;
    }

    @Test
    public void addDict(){
        DictDto dictDto = getDictDto();

        given(dictMapper.insert(any(Dict.class))).willReturn(1);

        dictService.addDict(dictDto);

        dictDto.setDictTypeId(1L);
        dictService.addDict(dictDto);
    }

    @Test(expected = ServiceException.class)
    public void addDict2(){
        given(dictMapper.insert(any(Dict.class))).willReturn(1);

        dictService.addDict(null);
    }

    @Test
    public void selectByCode(){
        given(dictMapper.selectByCode(anyString())).willReturn(new ArrayList<>());

        dictService.selectByCode("");
    }

    @Test
    public void selectByParentCode(){
        given(dictMapper.selectByParentCode(anyString())).willReturn(new ArrayList<>());

        dictService.selectByParentCode("");
    }

    @Test
    public void list(){
        given(dictMapper.list(any(Page.class),anyString())).willReturn(new Page<>());

        dictService.list("");
    }



}
