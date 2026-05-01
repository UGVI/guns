package cn.stylefeng.roses.ent.mobile.manage.enums;

import lombok.Getter;

/**
 * 通用选人组件的选择类型
 *
 * @author fengshuonan
 * @since 2024-04-02 14:58
 */
@Getter
public enum CommonSelectTypeEnum {

    /**
     * 机构
     */
    ORG(1, "机构"),

    /**
     * 人员
     */
    USER(2, "人员");

    private final Integer code;

    private final String message;

    CommonSelectTypeEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

}
