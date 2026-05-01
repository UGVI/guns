package cn.stylefeng.roses.ent.saas.modular.manager.enums;

import cn.stylefeng.roses.kernel.rule.constants.RuleConstants;
import cn.stylefeng.roses.kernel.rule.exception.AbstractExceptionEnum;
import lombok.Getter;

/**
 * 租户初始化日志异常相关枚举
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
@Getter
public enum TenantInitLogExceptionEnum implements AbstractExceptionEnum {

    /**
     * 查询结果不存在
     */
    TENANT_INIT_LOG_NOT_EXISTED(RuleConstants.USER_OPERATION_ERROR_TYPE_CODE +  "10001", "查询结果不存在");

    /**
     * 错误编码
     */
    private final String errorCode;

    /**
     * 提示用户信息
     */
    private final String userTip;

    TenantInitLogExceptionEnum(String errorCode, String userTip) {
        this.errorCode = errorCode;
        this.userTip = userTip;
    }

}
