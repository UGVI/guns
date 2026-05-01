package cn.stylefeng.roses.ent.saas.sdk.factory;

import cn.stylefeng.roses.kernel.db.api.pojo.druid.DruidProperties;
import cn.stylefeng.roses.kernel.db.api.util.DbNameReplaceUtil;
import cn.stylefeng.roses.kernel.dsctn.api.pojo.request.DatabaseInfoRequest;
import cn.stylefeng.roses.kernel.saas.api.pojo.SaasCustomDataSource;

/**
 * 数据源信息创建工厂
 *
 * @author fengshuonan
 * @date 2021/2/18 17:47
 */
public class DataBaseInfoFactory {

    /**
     * 数据源信息创建
     *
     * @author fengshuonan
     * @date 2021/2/18 17:47
     */
    public static DatabaseInfoRequest createDataBaseInfo(DruidProperties druidProperties, String databaseName) {

        DatabaseInfoRequest databaseInfo = new DatabaseInfoRequest();

        databaseInfo.setDbName(databaseName);
        databaseInfo.setJdbcDriver(druidProperties.getDriverClassName());
        databaseInfo.setUsername(druidProperties.getUsername());
        databaseInfo.setPassword(druidProperties.getPassword());

        //根据旧的url，拼接新的url
        String newUrl = DbNameReplaceUtil.replaceDatabaseName(druidProperties.getUrl(), databaseName);
        databaseInfo.setJdbcUrl(newUrl);

        return databaseInfo;
    }

    /**
     * 根据自定义的url配置，进行创建DruidProperties
     *
     * @author fengshuonan
     * @since 2025/5/7 22:33
     */
    public static DruidProperties createDruidProperties(SaasCustomDataSource saasCustomDataSource) {
        DruidProperties druidProperties = new DruidProperties();
        druidProperties.setUrl(saasCustomDataSource.getJdbcUrl());
        druidProperties.setUsername(saasCustomDataSource.getJdbcAccount());
        druidProperties.setPassword(saasCustomDataSource.getJdbcPassword());
        druidProperties.setDriverClassName(saasCustomDataSource.getJdbcClass());
        return druidProperties;
    }

}
