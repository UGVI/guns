package cn.stylefeng.roses.kernel.wecom.modular.org.enums;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import lombok.Getter;

/**
 * 企业微信部门同步动作类型
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Getter
public enum WeComOrgSyncActionEnum implements ReadableEnum<WeComOrgSyncActionEnum> {

    /**
     * 新增
     */
    CREATE(1, "新增"),

    /**
     * 更新
     */
    UPDATE(2, "更新"),

    /**
     * 无变化
     */
    UNCHANGED(3, "无变化"),

    /**
     * 恢复（此前已软删，企微侧仍存在）
     */
    RESTORE(4, "恢复"),

    /**
     * 软删除（企微侧已不存在）
     */
    REMOVE(5, "软删除");

    private final Integer code;

    private final String message;

    WeComOrgSyncActionEnum(Integer code, String message) {
        this.code = code;
        this.message = message;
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
    public WeComOrgSyncActionEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (WeComOrgSyncActionEnum value : WeComOrgSyncActionEnum.values()) {
            if (value.code.equals(Convert.toInt(originValue))) {
                return value;
            }
        }
        return null;
    }

}
