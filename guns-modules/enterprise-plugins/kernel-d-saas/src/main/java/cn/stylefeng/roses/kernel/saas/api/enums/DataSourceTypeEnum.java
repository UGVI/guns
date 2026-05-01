package cn.stylefeng.roses.kernel.saas.api.enums;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import com.baomidou.mybatisplus.annotation.EnumValue;
import com.fasterxml.jackson.annotation.JsonCreator;
import com.fasterxml.jackson.annotation.JsonValue;
import lombok.Getter;

/**
 * 数据源选择枚举类
 *
 * @author fengshuonan
 * @since 2025-05-04 23:11:22
 */
@Getter
public enum DataSourceTypeEnum implements ReadableEnum<DataSourceTypeEnum> {

    /**
     * 当前数据源
     */
    ITEM_1(1, "当前数据源"),

    /**
     * 其他数据源
     */
    ITEM_2(2, "其他数据源");

    @EnumValue
    @JsonValue
    private final Integer code;

    private final String message;

    DataSourceTypeEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
    }

    /**
     * 根据code获取枚举，用在Controller请求中解析枚举类型
     *
     * @author fengshuonan
     * @since 2025-05-04 23:11:22
     */
    @JsonCreator(mode = JsonCreator.Mode.DELEGATING)
    public static DataSourceTypeEnum codeToEnum(String code) {
        if (null != code) {
            for (DataSourceTypeEnum enumItem : DataSourceTypeEnum.values()) {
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
     * @since 2025-05-04 23:11:22
     */
    public static String codeToMessage(String code) {
        if (null != code) {
            for (DataSourceTypeEnum enumItem : DataSourceTypeEnum.values()) {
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
    public DataSourceTypeEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (DataSourceTypeEnum value : DataSourceTypeEnum.values()) {
            if (value.code.toString().equals(originValue)) {
                return value;
            }
        }
        return null;
    }

}