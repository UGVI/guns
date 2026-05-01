package cn.stylefeng.roses.ent.saas.modular.manager.timer;

import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantLink;
import cn.stylefeng.roses.ent.saas.modular.auth.service.TenantLinkService;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.TenantInitLog;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantInitLogService;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantService;
import cn.stylefeng.roses.ent.saas.sdk.util.SqlRunUtil;
import cn.stylefeng.roses.kernel.db.api.pojo.druid.DruidProperties;
import cn.stylefeng.roses.kernel.db.mp.tenant.context.TenantSwitchContext;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;
import cn.stylefeng.roses.kernel.dsctn.api.DataSourceApi;
import cn.stylefeng.roses.kernel.dsctn.context.DataSourceContext;
import cn.stylefeng.roses.kernel.saas.api.enums.DataModeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.enums.TenantStatusEnum;
import cn.stylefeng.roses.kernel.saas.api.util.TenantUtil;
import cn.stylefeng.roses.kernel.sys.modular.org.service.HrOrganizationService;
import cn.stylefeng.roses.kernel.sys.modular.position.service.HrPositionService;
import cn.stylefeng.roses.kernel.sys.modular.role.service.SysRoleService;
import cn.stylefeng.roses.kernel.sys.modular.user.service.SysUserService;
import cn.stylefeng.roses.kernel.timer.api.TimerAction;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Component;

import java.util.Date;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * 每天一次，检查需要清空的租户的数据
 * <p>
 * 租户数据在删除后，需要1个月才真实删除数据
 *
 * @author fengshuonan
 * @since 2025/5/5 16:26
 */
@Component
public class CleanDeletedTenantInfo implements TimerAction {

    @Resource
    private TenantService tenantService;

    @Resource
    private TenantLinkService tenantLinkService;

    @Resource
    private TenantInitLogService tenantInitLogService;

    @Resource
    private DataSourceApi dataSourceApi;

    @Resource
    private SysUserService sysUserService;

    @Resource
    private HrOrganizationService hrOrganizationService;

    @Resource
    private SysRoleService sysRoleService;

    @Resource
    private HrPositionService hrPositionService;

    @Override
    public void action(String params) {

        // 检查比对当前日期是否有需要删除的租户
        LambdaQueryWrapper<Tenant> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Tenant::getStatusFlag, TenantStatusEnum.ITEM_3.getCode());
        wrapper.le(Tenant::getScheduledDeletionTime, DateUtil.formatDateTime(new Date()));
        wrapper.select(Tenant::getTenantId, Tenant::getDataMode, Tenant::getTenantCode);
        List<Tenant> needToDeleteTenantList = this.tenantService.list(wrapper);
        if (ObjectUtil.isEmpty(needToDeleteTenantList)) {
            return;
        }

        Set<Long> needToDeleteTenantIdList = needToDeleteTenantList.stream().map(Tenant::getTenantId).collect(Collectors.toSet());

        // 删除租户
        this.tenantService.removeByIds(needToDeleteTenantIdList);

        // 删除租户关联的功能包
        tenantLinkService.remove(new LambdaQueryWrapper<TenantLink>().in(TenantLink::getTenantId, needToDeleteTenantIdList));

        // 删除租户初始化日志
        tenantInitLogService.remove(new LambdaQueryWrapper<TenantInitLog>().in(TenantInitLog::getTenantId, needToDeleteTenantIdList));

        // 删除租户的具体数据
        for (Tenant tenant : needToDeleteTenantList) {
            this.deleteTenantBusinessData(tenant);
        }

    }

    /**
     * 删除租户的业务数据
     * <p>
     * 如果是租户id方式隔离的数据，则按需删除用户、角色、菜单、权限之类的信息
     * 如果是按库方式隔离的数据，则删除整个租户库直接
     *
     * @author fengshuonan
     * @since 2025/5/5 16:55
     */
    private void deleteTenantBusinessData(Tenant tenant) {

        // 如果是租户id方式隔离
        if (tenant.getDataMode().equals(DataModeTypeEnum.ITEM_1.getCode())) {
            TenantSwitchInfo tenantSwitchInfo = new TenantSwitchInfo(tenant.getTenantId(), tenant.getTenantCode(), tenant.getDataMode());

            // 切换租户，依次清除用户、机构、职务、角色和关联信息
            TenantSwitchContext.me().changeTenant(tenantSwitchInfo, () -> {

                // 删除租户下的用户信息
                this.sysUserService.remove(new LambdaQueryWrapper<>());

                // 删除租户下的组织机构信息
                this.hrOrganizationService.remove(new LambdaQueryWrapper<>());

                // 删除租户下的职务信息
                this.hrPositionService.remove(new LambdaQueryWrapper<>());

                // 删除租户下的角色信息
                this.sysRoleService.remove(new LambdaQueryWrapper<>());

                return 0;
            });
        }

        // 如果是数据库分离的方式，则直接删除数据库
        else if (tenant.getDataMode().equals(DataModeTypeEnum.ITEM_2.getCode())) {

            // 获取指定数据源的信息
            String dsCode = TenantUtil.getTenantDatasourceCode(tenant.getTenantCode());
            DruidProperties druidProperties = DataSourceContext.getDataSourcesConfs().get(dsCode);

            // 删除租户的真实库
            SqlRunUtil.dropDatabase(druidProperties, dsCode);

            // 删除租户的数据源的配置
            dataSourceApi.deleteByDatasourceCode(dsCode);
        }
    }

}
