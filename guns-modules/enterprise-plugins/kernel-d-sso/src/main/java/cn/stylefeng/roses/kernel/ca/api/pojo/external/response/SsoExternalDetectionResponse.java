package cn.stylefeng.roses.kernel.ca.api.pojo.external.response;

import cn.stylefeng.roses.kernel.ca.api.pojo.sso.CaLoginUser;
import lombok.Data;


/**
 * 外部系统detection的响应
 *
 * @author fengshuonan
 * @date 2021/2/23 11:17
 */
@Data
public class SsoExternalDetectionResponse {

    /**
     * 是否存在CA会话
     */
    private Boolean haveCaSession;

    /**
     * CA登录用户信息
     */
    private CaLoginUser caLoginUser;

}
