package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.ServiceException;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.Dept;
import cn.stylefeng.guns.modular.system.mapper.DeptMapper;
import org.junit.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;

import static org.mockito.ArgumentMatchers.*;
import static org.mockito.BDDMockito.given;


/**
 * @author 刘路 &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class DeptServiceTest extends BaseJunit {

    @Autowired
    private DeptService deptService;

    @MockBean
    private DeptMapper deptMapper;


    private Dept getDept(){
        Dept dept = new Dept();
        dept.setDeptId(1L);
        dept.setSimpleName("test");
        dept.setFullName("test");
        dept.setPid(1L);
        dept.setDescription("test");
        return dept;
    }

    /**
     * 同时测试
     * deptSetPids
     */
    @Test
    public void addDept(){
        Dept dept = getDept();

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.insert(any(Dept.class))).willReturn(1);

        deptService.addDept(dept);
    }

    @Test
    public void deptSetPids(){
        Dept dept = getDept();
        dept.setPid(0L);

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.insert(any(Dept.class))).willReturn(1);

        deptService.addDept(dept);
    }

    @Test(expected = ServiceException.class)
    public void addDept2(){
        Dept dept = getDept();

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.insert(any(Dept.class))).willReturn(1);

        deptService.addDept(null);
    }

    @Test
    public void editDept(){
        Dept dept = getDept();

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.updateById(any(Dept.class))).willReturn(1);

        deptService.editDept(dept);
    }

    @Test(expected = ServiceException.class)
    public void editDept2(){
        Dept dept = getDept();

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.updateById(any(Dept.class))).willReturn(1);

        deptService.editDept(null);
    }

    @Test
    public void deleteDept(){
        Dept dept = getDept();
        ArrayList deptList = new ArrayList();
        deptList.add(getDept());

        given(deptMapper.selectById(anyLong())).willReturn(dept);
        given(deptMapper.selectList(any(QueryWrapper.class))).willReturn(deptList);
        given(deptMapper.deleteById(anyLong())).willReturn(1);

        deptService.deleteDept(1L);
    }

    @Test
    public void tree(){
        given(deptMapper.tree()).willReturn(new ArrayList<>());

        deptService.tree();
    }

    @Test
    public void treeviewNodes(){
        given(deptMapper.treeviewNodes()).willReturn(new ArrayList<>());

        deptService.treeviewNodes();
    }

    @Test
    public void list(){
        given(deptMapper.list(any(Page.class), anyString(), anyString())).willReturn(new Page<>());

        deptService.list("","1");
    }


}
