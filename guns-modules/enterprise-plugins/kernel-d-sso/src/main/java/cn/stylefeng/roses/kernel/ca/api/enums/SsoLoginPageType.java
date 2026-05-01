package cn.stylefeng.roses.kernel.ca.api.enums;


import lombok.Getter;

/**
 * 单点登录url的类型
 *
 * @author fengshuonan
 * @date 2021/1/22 12:05
 */
@Getter
public enum SsoLoginPageType {

    /**
     * 应用自定义登录界面
     */
    CUSTOM(1, "应用自定义登录界面"),

    /**
     * 使用CA服务统一登录界面
     */
    UNIFY(2, "使用CA服务统一登录界面");

    private final Integer code;

    private final String message;

    SsoLoginPageType(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

}
