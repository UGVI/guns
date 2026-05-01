package cn.stylefeng.roses.ent.saas.sdk;

import cn.hutool.extra.spring.SpringUtil;
import cn.stylefeng.roses.ent.saas.sdk.factory.DataBaseInfoFactory;
import cn.stylefeng.roses.ent.saas.sdk.util.SqlRunUtil;
import cn.stylefeng.roses.kernel.db.api.exception.DaoException;
import cn.stylefeng.roses.kernel.db.api.exception.enums.FlywayExceptionEnum;
import cn.stylefeng.roses.kernel.db.api.pojo.druid.DruidProperties;
import cn.stylefeng.roses.kernel.dsctn.api.DataSourceApi;
import cn.stylefeng.roses.kernel.dsctn.api.pojo.request.DatabaseInfoRequest;
import cn.stylefeng.roses.kernel.dsctn.context.DataSourceContext;
import cn.stylefeng.roses.kernel.saas.api.DbModeSaasApi;
import cn.stylefeng.roses.kernel.saas.api.exception.SaasException;
import cn.stylefeng.roses.kernel.saas.api.exception.enums.SaasExceptionEnum;
import cn.stylefeng.roses.kernel.saas.api.pojo.SaasCustomDataSource;
import cn.stylefeng.roses.kernel.saas.api.util.TenantUtil;
import lombok.extern.slf4j.Slf4j;
import org.flywaydb.core.Flyway;
import org.springframework.stereotype.Service;

import javax.sql.DataSource;

/**
 * 数据隔离模式的SaaS操作API
 *
 * @author fengshuonan
 * @since 2025/5/4 17:23
 */
@Slf4j
@Service
public class DbModeSaasApiImpl implements DbModeSaasApi {

    @Override
    public void initTenantDb(String tenantCode, SaasCustomDataSource saasCustomDataSource) {

        // 如果参数有传递数据库连接信息，则以参数为准
        DruidProperties druidProperties = null;
        if (saasCustomDataSource != null) {
            druidProperties = DataBaseInfoFactory.createDruidProperties(saasCustomDataSource);
        } else {
            druidProperties = SpringUtil.getBean(DruidProperties.class);
        }

        // 1. 创建租户数据库
        String databaseName = TenantUtil.getTenantDatasourceCode(tenantCode);
        SqlRunUtil.createDatabase(druidProperties, databaseName);

        // 2. 创建租户的数据源记录
        DataSourceApi databaseInfoService = null;
        try {
            databaseInfoService = SpringUtil.getBean(DataSourceApi.class);
        } catch (Exception e) {
            log.error("创建租户数据源记录失败", e);
            throw new SaasException(SaasExceptionEnum.TENANT_DB_CREATE_ERROR, "未开启多数据源模块，无法找到DataSourceApi Bean");
        }

        // 如果是本数据源则直接创建，如果是非本数据源，则根据参数单独创建
        DatabaseInfoRequest dataBaseInfo;
        dataBaseInfo = DataBaseInfoFactory.createDataBaseInfo(druidProperties, databaseName);
        databaseInfoService.add(dataBaseInfo);

        // 3. 采用flyway进行数据库的初始化
        this.initDatabaseByFlyway(tenantCode);
    }

    @Override
    public void initDatabaseByFlyway(String tenantCode) {

        String databaseName = TenantUtil.getTenantDatasourceCode(tenantCode);
        DataSource dataSource = DataSourceContext.getDataSources().get(databaseName);

        // 当迁移时发现目标schema非空，而且带有没有元数据的表时，是否自动执行基准迁移，默认false.
        boolean baselineOnMigrate = true;

        // 是否允许无序的迁移 开发环境最好开启, 生产环境关闭
        boolean outOfOrder = true;

        // 是否开启占位符
        boolean enablePlaceholder = false;

        try {
            // flyway配置
            Flyway flyway = Flyway

                    .configure(DbModeSaasApiImpl.class.getClassLoader())

                    .dataSource(dataSource)

                    // 迁移脚本的位置
                    .locations("classpath:saas/migration/mysql")

                    // 当迁移时发现目标schema非空，而且带有没有元数据的表时，是否自动执行基准迁移
                    .baselineOnMigrate(baselineOnMigrate)

                    // 是否允许无序的迁移 开发环境最好开启 , 生产环境关闭
                    .outOfOrder(outOfOrder)

                    // 是否开启占位符
                    .placeholderReplacement(enablePlaceholder)

                    // 忽略丢失的脚本
                    .ignoreMissingMigrations(true)

                    .load();

            // 执行迁移
            flyway.migrate();

        } catch (Exception e) {
            log.error("flyway初始化失败", e);
            throw new DaoException(FlywayExceptionEnum.FLYWAY_MIGRATE_ERROR, e.getMessage());
        }
    }

}
