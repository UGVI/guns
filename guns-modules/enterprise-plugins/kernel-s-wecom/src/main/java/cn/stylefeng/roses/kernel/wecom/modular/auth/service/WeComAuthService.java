package cn.stylefeng.roses.kernel.wecom.modular.auth.service;

import cn.stylefeng.roses.kernel.auth.api.pojo.auth.LoginResponse;

/**
 * 企业微信登录服务
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
public interface WeComAuthService {

    /**
     * 企业微信扫码登录
     *
     * @param code 前端扫码成功后获取的授权码
     * @author fengshuonan
     * @since 2026/06/27
     */
    LoginResponse auth(String code);

}
