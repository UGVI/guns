package cn.stylefeng.roses.kernel.wecom.core.exception.enums;

import cn.stylefeng.roses.kernel.rule.constants.RuleConstants;
import cn.stylefeng.roses.kernel.rule.exception.AbstractExceptionEnum;
import lombok.Getter;

/**
 * 企业微信模块异常枚举
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Getter
public enum WeComExceptionEnum implements AbstractExceptionEnum {

    /**
     * 登录失败
     */
    LOGIN_FAILED(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20003", "登录失败"),

    /**
     * 获取 access_token 失败
     */
    GET_ACCESS_TOKEN_FAILED(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20003", "获取企业微信access_token失败"),

    /**
     * 获取用户信息失败
     */
    GET_USER_INFO_FAILED(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20004", "获取企业微信用户信息失败"),

    /**
     * 获取部门列表失败
     */
    GET_DEPARTMENT_LIST_FAILED(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20006", "获取企业微信部门列表失败"),

    /**
     * 获取成员 id 列表失败
     */
    GET_USER_ID_LIST_FAILED(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20007", "获取企业微信成员id列表失败"),

    /**
     * 同步任务进行中
     */
    SYNC_IN_PROGRESS(RuleConstants.BUSINESS_ERROR_TYPE_CODE + "20008", "已有企业微信同步任务进行中，请稍后再试");

    private final String errorCode;
    private final String userTip;

    WeComExceptionEnum(String errorCode, String userTip) {
        this.errorCode = errorCode;
        this.userTip = userTip;
    }

}
