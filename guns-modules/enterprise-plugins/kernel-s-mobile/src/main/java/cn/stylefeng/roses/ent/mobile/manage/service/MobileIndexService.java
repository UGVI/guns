package cn.stylefeng.roses.ent.mobile.manage.service;

import cn.stylefeng.roses.ent.mobile.manage.pojo.index.MobilePersonInfoRequest;
import cn.stylefeng.roses.ent.mobile.manage.pojo.index.MobileUserIndexInfo;

/**
 * 移动端首页接口
 *
 * @author fengshuonan
 * @since 2024/3/20 23:11
 */
public interface MobileIndexService {

    /**
     * 获取移动端首页用户信息
     *
     * @author fengshuonan
     * @since 2024/3/20 23:11
     */
    MobileUserIndexInfo getUserIndexInfo();

    /**
     * 移动端-更新个人信息的请求
     *
     * @author fengshuonan
     * @since 2024/3/21 21:11
     */
    void updateUserInfo(MobilePersonInfoRequest mobilePersonInfoRequest);

}
