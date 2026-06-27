package cn.stylefeng.roses.kernel.wecom.modular.org.enums;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.rule.base.ReadableEnum;
import lombok.Getter;

/**
 * 企业微信部门同步 SSE 事件类型
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Getter
public enum WeComOrgSyncEventTypeEnum implements ReadableEnum<WeComOrgSyncEventTypeEnum> {

    /**
     * 同步开始
     */
    START(10, "同步开始"),

    /**
     * 获取 access_token
     */
    FETCH_TOKEN(20, "获取凭证"),

    /**
     * 拉取企业微信部门
     */
    FETCH_DEPARTMENTS(30, "拉取部门"),

    /**
     * 加载本地已有数据
     */
    LOAD_LOCAL(40, "加载本地数据"),

    /**
     * 处理单个部门
     */
    PROCESS_DEPARTMENT(50, "处理部门"),

    /**
     * 构建组织树
     */
    BUILD_TREE(60, "构建组织树"),

    /**
     * 持久化数据
     */
    PERSIST(70, "写入数据库"),

    /**
     * 清理已删除部门
     */
    CLEAN_REMOVED(80, "清理失效部门"),

    /**
     * 同步完成
     */
    COMPLETE(90, "同步完成"),

    /**
     * 同步失败
     */
    ERROR(99, "同步失败");

    private final Integer code;

    private final String message;

    WeComOrgSyncEventTypeEnum(Integer code, String message) {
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
    public WeComOrgSyncEventTypeEnum parseToEnum(String originValue) {
        if (ObjectUtil.isEmpty(originValue)) {
            return null;
        }
        for (WeComOrgSyncEventTypeEnum value : WeComOrgSyncEventTypeEnum.values()) {
            if (value.code.equals(Convert.toInt(originValue))) {
                return value;
            }
        }
        return null;
    }

}
