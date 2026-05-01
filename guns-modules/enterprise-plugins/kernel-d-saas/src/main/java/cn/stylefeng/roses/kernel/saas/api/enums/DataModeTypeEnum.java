package cn.stylefeng.roses.kernel.saas.api.enums;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import com.baomidou.mybatisplus.annotation.EnumValue;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonValue;
import lombok.Getter;

/**
 * 数据隔离方式枚举类
 *
 * @author fengshuonan
 * @since 2025-05-04 14:48:24
 */
@Getter
public enum DataModeTypeEnum implements ReadableEnum<DataModeTypeEnum> {

    /**
     * 租户id隔离
     */
    ITEM_1(1, "租户id隔离"),

    /**
     * 数据库分离
     */
    ITEM_2(2, "数据库分离");

    @EnumValue
    @JsonValue
    private final Integer code;

    private final String message;

    DataModeTypeEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    /**
     * 根据code获取枚举，用在Controller请求中解析枚举类型
     *
     * @author fengshuonan
     * @since 2025-05-04 14:48:24
     */
    @JsonCreator(mode = JsonCreator.Mode.DELEGATING)
    public static DataModeTypeEnum codeToEnum(String code) {
        if (null != code) {
            for (DataModeTypeEnum enumItem : DataModeTypeEnum.values()) {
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
     * @since 2025-05-04 14:48:24
     */
    public static String codeToMessage(String code) {
        if (null != code) {
            for (DataModeTypeEnum enumItem : DataModeTypeEnum.values()) {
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
    public DataModeTypeEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (DataModeTypeEnum value : DataModeTypeEnum.values()) {
            if (value.code.toString().equals(originValue)) {
                return value;
            }
        }
        return null;
    }

}