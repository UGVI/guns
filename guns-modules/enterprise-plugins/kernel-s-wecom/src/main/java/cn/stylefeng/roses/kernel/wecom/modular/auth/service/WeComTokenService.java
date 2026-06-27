package cn.stylefeng.roses.kernel.wecom.modular.auth.service;

import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComAccessTokenResponse;

/**
 * 企业微信 access_token 服务
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
public interface WeComTokenService {

    /**
     * 获取企业微信 access_token
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComAccessTokenResponse getAccessToken();

}
