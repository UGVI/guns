package cn.stylefeng.roses.kernel.auth.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 认证token响应结果
 *
 * @author fengshuonan
 * @since 2023/10/25 22:21
 */
@Data
public class AuthTokenResponse {

    /**
     * 客户端token
     */
    @ChineseDescription("客户端token")
    private String token;

}
