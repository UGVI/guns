package cn.stylefeng.guns.modular.system.model;

import cn.stylefeng.guns.base.BaseJunit;
import org.junit.Test;

import java.lang.reflect.InvocationTargetException;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-25
 */
public class ModelTest extends BaseJunit {

    @Test
    public void test() throws IllegalAccessException, InvocationTargetException, InstantiationException {
        testGetSetToStringHashEq(DeptDto.class);
        testGetSetToStringHashEq(DictDto.class);
        testGetSetToStringHashEq(MenuDto.class);
        testGetSetToStringHashEq(RoleDto.class);
        testGetSetToStringHashEq(UserDto.class);
    }
}
