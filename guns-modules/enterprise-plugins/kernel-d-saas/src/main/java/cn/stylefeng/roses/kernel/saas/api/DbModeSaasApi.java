package cn.stylefeng.roses.kernel.saas.api;

import cn.stylefeng.roses.kernel.saas.api.pojo.SaasCustomDataSource;

/**
 * 数据隔离模式的SaaS操作API
 *
 * @author fengshuonan
 * @since 2025/5/4 17:11
 */
public interface DbModeSaasApi {

    /**
     * 创建租户数据库，初始化租户的数据
     *
     * @param tenantCode           租户的编码
     * @param saasCustomDataSource 初始化租户的时候，单独给这个租户添加数据源，
     *                             可以传null，如果null就是在当前数据源下创建库
     * @author fengshuonan
     * @since 2025/5/4 17:23
     */
    void initTenantDb(String tenantCode, SaasCustomDataSource saasCustomDataSource);

    /**
     * 使用flyway初始化数据
     *
     * @author fengshuonan
     * @since 2025/5/4 17:46
     */
    void initDatabaseByFlyway(String tenantCode);

}
