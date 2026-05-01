package cn.stylefeng.roses.kernel.saas.api.util;

import cn.stylefeng.roses.kernel.rule.constants.RuleConstants;

/**
 * 租户相关的工具类
 *
 * @author fengshuonan
 * @since 2025/5/5 17:07
 */
public class TenantUtil {

    /**
     * 获取租户数据源的编码
     *
     * @author fengshuonan
     * @since 2025/5/5 17:08
     */
    public static String getTenantDatasourceCode(String tenantCode) {
        return RuleConstants.TENANT_DB_PREFIX + tenantCode;
    }

}
