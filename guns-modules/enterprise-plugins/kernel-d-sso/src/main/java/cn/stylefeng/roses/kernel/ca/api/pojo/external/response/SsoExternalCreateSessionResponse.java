package cn.stylefeng.roses.kernel.ca.api.pojo.external.response;

import lombok.Data;

/**
 * 创建会话的
 *
 * @author fengshuonan
 * @date 2021/2/23 11:43
 */
@Data
public class SsoExternalCreateSessionResponse {

    /**
     * 创建完session之后，返回caToken
     */
    private String caToken;

}
