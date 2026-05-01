package cn.stylefeng.roses.kernel.manage.enums;

import lombok.Getter;

/**
 * 绑定类型的枚举
 *
 * @author fengshuonan
 * @since 2023/10/25 18:17
 */
@Getter
public enum BindTypeEnum {

    /**
     * 全选
     */
    TOTAL(1, "全选"),

    /**
     * 选择单个资源
     */
    SINGLE(2, "选择单个资源");

    private final Integer code;

    private final String message;

    BindTypeEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

}
