package cn.stylefeng.roses.kernel.wecom.modular.auth.service.impl;

import cn.stylefeng.roses.kernel.wecom.core.client.WeComApiClient;
import cn.stylefeng.roses.kernel.wecom.core.exception.WeComException;
import cn.stylefeng.roses.kernel.wecom.core.exception.enums.WeComExceptionEnum;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComAccessTokenResponse;
import cn.stylefeng.roses.kernel.wecom.core.properties.WeComProperties;
import cn.stylefeng.roses.kernel.wecom.modular.auth.service.WeComTokenService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * 企业微信 access_token 服务实现
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@Service
public class WeComTokenServiceImpl implements WeComTokenService {

    @Resource
    private WeComApiClient weComApiClient;

    @Resource
    private WeComProperties weComProperties;

    /**
     * 获取企业微信 access_token
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    @Override
    public WeComAccessTokenResponse getAccessToken() {
        WeComAccessTokenResponse response = weComApiClient.getAccessToken(weComProperties.getCorpId(), weComProperties.getCorpSecret());
        if (response.getErrcode() != null && response.getErrcode() != 0) {
            log.error("获取企业微信 access_token 失败，errcode={}，errmsg={}", response.getErrcode(), response.getErrmsg());
            throw new WeComException(WeComExceptionEnum.GET_ACCESS_TOKEN_FAILED);
        }
        log.info("获取企业微信 access_token 成功");
        return response;
    }

}
