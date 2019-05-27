package cn.stylefeng.guns.core.common.node;

import cn.stylefeng.guns.base.BaseJunit;
import org.junit.Test;

import java.lang.reflect.InvocationTargetException;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class NodeTest extends BaseJunit {
    @Test
    public void test() throws IllegalAccessException, InvocationTargetException, InstantiationException {
        testGetSetToStringHashEq(MenuNode.class);
        testGetSetToStringHashEq(ZTreeNode.class);
        testGetSetToStringHashEq(TreeviewNode.class);
    }
}
