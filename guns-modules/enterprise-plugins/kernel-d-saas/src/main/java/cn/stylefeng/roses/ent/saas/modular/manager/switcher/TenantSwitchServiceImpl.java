package cn.stylefeng.roses.ent.saas.modular.manager.switcher;

import cn.stylefeng.roses.kernel.db.mp.tenant.SaasServiceApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.TenantSwitchApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.holder.TenantIdHolder;
import cn.stylefeng.roses.kernel.db.mp.tenant.holder.TenantSwitchHolder;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;
import cn.stylefeng.roses.kernel.dsctn.api.constants.DatasourceContainerConstants;
import cn.stylefeng.roses.kernel.dsctn.api.context.CurrentDataSourceContext;
import cn.stylefeng.roses.kernel.saas.api.enums.DataModeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.util.TenantUtil;
import jakarta.annotation.Resource;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Service;

import java.util.function.Supplier;

/**
 * 租户切换的业务
 *
 * @author fengshuonan
 * @since 2025/5/5 11:23
 */
@Service
@Primary
public class TenantSwitchServiceImpl implements TenantSwitchApi {

    @Resource
    private SaasServiceApi saasServiceApi;

    @Override
    public <T> T changeTenant(String tenantCode, Supplier<T> action) {

        // 获取租户的切换信息
        TenantSwitchInfo tenantSwitchInfo = saasServiceApi.getTenantSwitchInfo(tenantCode);
        if (tenantSwitchInfo == null) {
            return action.get();
        }

        return this.commonChangeTenant(action, tenantSwitchInfo);
    }

    @Override
    public <T> T changeTenant(Long tenantId, Supplier<T> action) {

        // 获取租户的切换信息
        TenantSwitchInfo tenantSwitchInfo = saasServiceApi.getTenantSwitchInfo(tenantId);
        if (tenantSwitchInfo == null) {
            return action.get();
        }

        return this.commonChangeTenant(action, tenantSwitchInfo);
    }

    @Override
    public <T> T changeTenant(TenantSwitchInfo tenantSwitchInfo, Supplier<T> action) {
        return this.commonChangeTenant(action, tenantSwitchInfo);
    }

    @Override
    public <T> T doNoTenantChange(Supplier<T> action) {

        // 获取当前的数据源名称
        String currentDatasourceName = CurrentDataSourceContext.getDataSourceName();

        try {
            // 去掉租户切换的逻辑，这个用在按租户id切割的情况下
            TenantSwitchHolder.set(false);

            // 设置数据源为主数据源
            CurrentDataSourceContext.setDataSourceName(DatasourceContainerConstants.MASTER_DATASOURCE_NAME);

            // 执行传入的逻辑
            return action.get();

        } finally {
            // 恢复租户切换逻辑
            TenantSwitchHolder.remove();

            // 恢复数据源
            CurrentDataSourceContext.setDataSourceName(currentDatasourceName);
        }

    }

    /**
     * 通用切换租户的信息
     *
     * @author fengshuonan
     * @since 2025/5/5 11:45
     */
    private <T> T commonChangeTenant(Supplier<T> action, TenantSwitchInfo tenantSwitchInfo) {

        // 如果是租户id的方式隔离
        if (DataModeTypeEnum.ITEM_1.getCode().equals(tenantSwitchInfo.getDataMode())) {

            // 保存当前租户的id
            Long currentTenantId = TenantIdHolder.get();

            try {
                // 切换租户
                TenantIdHolder.set(tenantSwitchInfo.getTenantId());

                // 执行传入的逻辑
                return action.get();

            } finally {

                // 恢复当前租户
                TenantIdHolder.set(currentTenantId);

            }

        }

        // 如果是数据库方式隔离的，库隔离的方式需要切库，同时也得切id
        else if (DataModeTypeEnum.ITEM_2.getCode().equals(tenantSwitchInfo.getDataMode())) {

            // 数据源的编码名称
            String needToChangeDatasourceName = TenantUtil.getTenantDatasourceCode(tenantSwitchInfo.getTenantCode());

            // 获取当前的数据源名称
            String currentDatasourceName = CurrentDataSourceContext.getDataSourceName();

            // 保存当前租户的id
            Long currentTenantId = TenantIdHolder.get();

            try {
                // 切换租户
                CurrentDataSourceContext.setDataSourceName(needToChangeDatasourceName);

                // 切换租户
                TenantIdHolder.set(tenantSwitchInfo.getTenantId());

                // 执行传入的逻辑
                return action.get();

            } finally {

                // 恢复当前租户
                CurrentDataSourceContext.setDataSourceName(currentDatasourceName);

                // 恢复当前租户
                TenantIdHolder.set(currentTenantId);

            }
        }

        return action.get();
    }

}
