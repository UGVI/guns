package cn.stylefeng.roses.kernel.saas.api.enums;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import com.baomidou.mybatisplus.annotation.EnumValue;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonValue;
import lombok.Getter;

/**
 * 租户状态枚举类
 *
 * @author fengshuonan
 * @since 2025-05-04 23:45:50
 */
@Getter
public enum TenantStatusEnum implements ReadableEnum<TenantStatusEnum> {

    /**
     * 启用
     */
    ITEM_1(1, "启用"),

    /**
     * 禁用
     */
    ITEM_2(2, "禁用"),

    /**
     * 准备删除
     */
    ITEM_3(3, "准备删除");

    @EnumValue
    @JsonValue
    private final Integer code;

    private final String message;

    TenantStatusEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    /**
     * 根据code获取枚举，用在Controller请求中解析枚举类型
     *
     * @author fengshuonan
     * @since 2025-05-04 23:45:50
     */
    @JsonCreator(mode = JsonCreator.Mode.DELEGATING)
    public static TenantStatusEnum codeToEnum(String code) {
        if (null != code) {
            for (TenantStatusEnum enumItem : TenantStatusEnum.values()) {
                if (enumItem.getCode().toString().equals(code)) {
                    return enumItem;
                }
            }
        }
        return null;
    }

    /**
     * 编码转化成中文含义
     *
     * @author fengshuonan
     * @since 2025-05-04 23:45:50
     */
    public static String codeToMessage(String code) {
        if (null != code) {
            for (TenantStatusEnum enumItem : TenantStatusEnum.values()) {
                if (enumItem.getCode().toString().equals(code)) {
                    return enumItem.getMessage();
                }
            }
        }
        return "未知";
    }

    @Override
    public Object getKey() {
        return this.code;
    }

    @Override
    public Object getName() {
        return this.message;
    }

    @Override
    public TenantStatusEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (TenantStatusEnum value : TenantStatusEnum.values()) {
            if (value.code.toString().equals(originValue)) {
                return value;
            }
        }
        return null;
    }

}