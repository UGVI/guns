package cn.stylefeng.roses.kernel.oauth2.modular.service;

import me.zhyd.oauth.model.AuthUser;

/**
 * 第三方登录服务
 *
 * @author fengshuonan
 * @date 2022/7/1 15:45
 */
public interface Oauth2LoginService {

    /**
     * 第三方登录
     *
     * @return 返回本系统能识别的token
     * @author fengshuonan
     * @date 2022/7/1 15:45
     */
    String oauthLogin(AuthUser oauthUser);

}
