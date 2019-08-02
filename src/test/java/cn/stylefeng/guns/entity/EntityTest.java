package cn.stylefeng.guns.entity;

import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.*;
import org.junit.Test;

import java.lang.reflect.InvocationTargetException;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-25
 */
public class EntityTest extends BaseJunit {

    @Test
    public void test() throws InstantiationException, IllegalAccessException, InvocationTargetException {
        testGetSetToStringHashEq(Menu.class);
        testGetSetToStringHashEq(User.class);
        testGetSetToStringHashEq(Dict.class);
        testGetSetToStringHashEq(Dept.class);
        testGetSetToStringHashEq(OperationLog.class);
        testGetSetToStringHashEq(Role.class);
        testGetSetToStringHashEq(FileInfo.class);
        testGetSetToStringHashEq(LoginLog.class);
        testGetSetToStringHashEq(Notice.class);
        testGetSetToStringHashEq(Relation.class);
    }

}
