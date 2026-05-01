package cn.stylefeng.roses.kernel.saas.api.enums;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import com.baomidou.mybatisplus.annotation.EnumValue;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonValue;
import lombok.Getter;

/**
 * 租户初始化状态枚举类
 *
 * @author fengshuonan
 * @since 2025-05-04 11:22:48
 */
@Getter
public enum TenantInitStatusEnum implements ReadableEnum<TenantInitStatusEnum> {

    /**
     * 进行中
     */
    ITEM_1(1, "进行中"),

    /**
     * 完成
     */
    ITEM_2(2, "完成"),

    /**
     * 异常
     */
    ITEM_3(3, "异常");

    @EnumValue
    @JsonValue
    private final Integer code;

    private final String message;

    TenantInitStatusEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    /**
     * 根据code获取枚举，用在Controller请求中解析枚举类型
     *
     * @author fengshuonan
     * @since 2025-05-04 11:22:48
     */
    @JsonCreator(mode = JsonCreator.Mode.DELEGATING)
    public static TenantInitStatusEnum codeToEnum(String code) {
        if (null != code) {
            for (TenantInitStatusEnum enumItem : TenantInitStatusEnum.values()) {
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
     * @since 2025-05-04 11:22:48
     */
    public static String codeToMessage(String code) {
        if (null != code) {
            for (TenantInitStatusEnum enumItem : TenantInitStatusEnum.values()) {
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
    public TenantInitStatusEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (TenantInitStatusEnum value : TenantInitStatusEnum.values()) {
            if (value.code.toString().equals(originValue)) {
                return value;
            }
        }
        return null;
    }

}