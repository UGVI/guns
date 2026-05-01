package cn.stylefeng.roses.ent.saas.modular.manager.service;

import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.TenantInitLog;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;

/**
 * 租户初始化日志服务类
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
public interface TenantInitLogService extends IService<TenantInitLog> {

    /**
     * 新增租户初始化的日志
     *
     * @author fengshuonan
     * @since 2025/5/4 11:19
     */
    void createInitLog(Long tenantId);

    /**
     * 将更新日志状态更新为完成
     *
     * @author fengshuonan
     * @since 2025/5/4 18:18
     */
    void updateInitLogSuccess(Long tenantId);

    /**
     * 更新日志状态为异常状态
     *
     * @author fengshuonan
     * @since 2025/5/4 18:20
     */
    void updateInitLogError(Long tenantId, String errorReason);

    /**
     * 给租户的列表，增加是否初始化完成的标识
     *
     * @author fengshuonan
     * @since 2025/5/8 23:19
     */
    void fillInitLogList(List<Tenant> tenantList);

}
