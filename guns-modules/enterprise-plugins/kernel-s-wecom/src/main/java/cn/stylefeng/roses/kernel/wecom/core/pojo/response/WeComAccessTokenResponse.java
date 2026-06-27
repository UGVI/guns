package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 企业微信 access_token 响应封装
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComAccessTokenResponse {

    /**
     * 出错返回码，为0表示成功，非0表示调用失败
     */
    @ChineseDescription("出错返回码")
    private Integer errcode;

    /**
     * 返回码提示语
     */
    @ChineseDescription("返回码提示语")
    private String errmsg;

    /**
     * 获取到的凭证，最长为512字节
     */
    @ChineseDescription("access_token凭证")
    private String access_token;

    /**
     * 凭证的有效时间（秒）
     */
    @ChineseDescription("凭证有效时间（秒）")
    private Integer expires_in;

}
