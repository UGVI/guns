package cn.stylefeng.guns.core.util;

import cn.stylefeng.guns.base.BaseJunit;
import org.junit.Assert;
import org.junit.Test;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-30
 */
public class KaptchaUtilTest extends BaseJunit {
    @Test
    public void getKaptchaOnOff(){
        Assert.assertNotNull(KaptchaUtil.getKaptchaOnOff());
    }
}
