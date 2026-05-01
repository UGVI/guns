package cn.stylefeng.roses.kernel.ca.api.pojo;

import lombok.Data;

/**
 * 远程sso的配置
 *
 * @author fengshuonan
 * @date 2021/3/4 11:01
 */
@Data
public class RemoteSsoProperties {

    /**
     * 集采sca的单点的url
     */
    private String scaSsoUrl;

    /**
     * cbd的单点的url
     */
    private String cbdSsoUrl;

    /**
     * cookie的域名
     */
    private String domain;

}
