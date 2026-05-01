package cn.stylefeng.roses.kernel.ca.api.context;

import cn.hutool.extra.spring.SpringUtil;
import cn.stylefeng.roses.kernel.ca.api.CaLoginUserApi;

/**
 * 快速获取用户的CA用户信息
 *
 * @author fengshuonan
 * @date 2020/10/17 10:30
 */
public class CaLoginContext {

    public static CaLoginUserApi me() {
        return SpringUtil.getBean(CaLoginUserApi.class);
    }

}
