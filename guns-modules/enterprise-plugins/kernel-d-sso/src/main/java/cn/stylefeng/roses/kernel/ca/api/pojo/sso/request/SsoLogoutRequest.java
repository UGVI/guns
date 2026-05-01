package cn.stylefeng.roses.kernel.ca.api.pojo.sso.request;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * sso单点登录退出的请求
 *
 * @author fengshuonan
 * @date 2021/2/1 13:43
 */
@Data
public class SsoLogoutRequest {

    /**
     * sso单点的客户端
     */
    @NotNull(message = "clientId不能为空")
    private Long clientId;

}
