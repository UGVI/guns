package cn.stylefeng.roses.ent.saas.modular.manager.service.impl;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.TenantInitLog;
import cn.stylefeng.roses.ent.saas.modular.manager.mapper.TenantInitLogMapper;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantInitLogService;
import cn.stylefeng.roses.kernel.saas.api.enums.TenantInitStatusEnum;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import org.springframework.stereotype.Service;

import java.util.Date;
import java.util.List;

/**
 * 租户初始化日志业务实现层
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
@Service
public class TenantInitLogServiceImpl extends ServiceImpl<TenantInitLogMapper, TenantInitLog> implements TenantInitLogService {

    @Override
    public void createInitLog(Long tenantId) {
        TenantInitLog tenantInitLog = new TenantInitLog();
        tenantInitLog.setTenantId(tenantId);
        tenantInitLog.setTenantInitStatus(TenantInitStatusEnum.ITEM_1.getCode());
        tenantInitLog.setBeginTime(new Date());
        this.save(tenantInitLog);
    }

    @Override
    public void updateInitLogSuccess(Long tenantId) {
        LambdaUpdateWrapper<TenantInitLog> wrapper = new LambdaUpdateWrapper<>();
        wrapper.eq(TenantInitLog::getTenantId, tenantId);
        wrapper.set(TenantInitLog::getTenantInitStatus, TenantInitStatusEnum.ITEM_2.getCode());
        wrapper.set(TenantInitLog::getEntTime, new Date());
        this.update(wrapper);
    }

    @Override
    public void updateInitLogError(Long tenantId, String errorReason) {
        LambdaUpdateWrapper<TenantInitLog> wrapper = new LambdaUpdateWrapper<>();
        wrapper.eq(TenantInitLog::getTenantId, tenantId);
        wrapper.set(TenantInitLog::getTenantInitStatus, TenantInitStatusEnum.ITEM_3.getCode());
        wrapper.set(TenantInitLog::getEntTime, new Date());

        // 过滤非法字符
        wrapper.set(TenantInitLog::getErrorLog, sanitize(errorReason));

        this.update(wrapper);
    }

    @Override
    public void fillInitLogList(List<Tenant> tenantList) {
        // 获取租户id列表
        List<Long> tenantIdList = tenantList.stream().map(Tenant::getTenantId).toList();

        // 查询这些租户的初始化状态
        LambdaUpdateWrapper<TenantInitLog> wrapper = new LambdaUpdateWrapper<>();
        wrapper.in(TenantInitLog::getTenantId, tenantIdList);
        List<TenantInitLog> tenantInitLogList = this.list(wrapper);

        // 循环这些租户，填充初始化状态
        if (ObjectUtil.isNotEmpty(tenantInitLogList)) {
            for (TenantInitLog tenantInitLog : tenantInitLogList) {
                for (Tenant tenant : tenantList) {
                    if (tenant.getTenantId().equals(tenantInitLog.getTenantId())) {
                        tenant.setTenantInitStatus(tenantInitLog.getTenantInitStatus());
                        tenant.setInitErrorLog(tenantInitLog.getErrorLog());
                    }
                }
            }
        }
    }

    /**
     * 过滤掉SQL中的非法字符
     *
     * @author fengshuonan
     * @since 2025/5/4 22:08
     */
    public static String sanitize(String input) {
        if (input == null) {
            return null;
        }

        // 移除常见的SQL注入字符
        String[] keywords = {"'", "\"", ";", "--", "/*", "*/", "xp_"};
        for (String keyword : keywords) {
            input = input.replace(keyword, "");
        }

        // 替换单引号为两个单引号（SQL转义）
        input = input.replace("'", "''");

        return input;
    }

}
