package cn.stylefeng.roses.kernel.wecom.modular.auth.controller;

import cn.stylefeng.roses.kernel.auth.api.pojo.auth.LoginResponse;
import cn.stylefeng.roses.kernel.rule.pojo.response.ResponseData;
import cn.stylefeng.roses.kernel.rule.pojo.response.SuccessResponseData;
import cn.stylefeng.roses.kernel.scanner.api.annotation.ApiResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.PostResource;
import cn.stylefeng.roses.kernel.wecom.modular.auth.service.WeComAuthService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * 企业微信登录接口
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@RestController
@ApiResource(name = "企业微信登录")
public class WeComAuthController {

    @Resource
    private WeComAuthService weComAuthService;

    /**
     * 企业微信扫码登录授权
     *
     * @param code 前端扫码成功后获取的授权码
     * @author fengshuonan
     * @since 2026/06/27
     */
    @PostResource(name = "扫码登录授权", path = "/wecom/auth", requiredLogin = false)
    public ResponseData<LoginResponse> auth(@RequestParam("code") String code) {
        LoginResponse result = weComAuthService.auth(code);
        return new SuccessResponseData<>(result);
    }

}
