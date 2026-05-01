package cn.stylefeng.roses.ent.saas.sdk.filter;

import cn.stylefeng.roses.kernel.auth.api.context.LoginContext;
import cn.stylefeng.roses.kernel.db.mp.tenant.SaasServiceApi;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;
import cn.stylefeng.roses.kernel.dsctn.api.context.CurrentDataSourceContext;
import cn.stylefeng.roses.kernel.saas.api.enums.DataModeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.util.TenantUtil;
import cn.stylefeng.roses.kernel.sys.api.constants.SysConstants;
import jakarta.annotation.Resource;
import jakarta.servlet.*;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;

import java.io.IOException;

/**
 * 租户数据源切割的Filter
 *
 * @author fengshuonan
 * @since 2025/5/4 18:28
 */
@Slf4j
public class TenantDataSourceFilter implements Filter {

    @Resource
    private SaasServiceApi saasServiceApi;

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws IOException, ServletException {
        try {
            HttpServletRequest httpRequest = (HttpServletRequest) request;

            // 在请求开始时设置数据源
            setTenantDataSource(httpRequest);

            // 继续后续处理
            chain.doFilter(request, response);
        } finally {
            // 在请求结束时清理数据源
            clearTenantDataSource();
        }
    }

    /**
     * 设置租户的数据源
     *
     * @author fengshuonan
     * @since 2025/5/4 18:29
     */
    private void setTenantDataSource(HttpServletRequest request) {
        //根据系统总开关来进行aop，获取当前用户登录的租户标识
        if (!LoginContext.me().hasLogin()) {
            return;
        }

        // 获取当前登录有用户的租户id
        Long tenantId = LoginContext.me().getLoginUser().getTenantId();

        // 如果是默认数据源不用再切
        if (SysConstants.DEFAULT_ROOT_TENANT_ID.equals(tenantId) || tenantId == null) {
            return;
        }

        // 获取租户是否需要切数据源
        TenantSwitchInfo tenantSwitchInfo = saasServiceApi.getTenantSwitchInfo(tenantId);
        if (tenantSwitchInfo == null) {
            return;
        }
        if (DataModeTypeEnum.ITEM_2.getCode().equals(tenantSwitchInfo.getDataMode())) {
            // 切换数据源，组成：前缀+租户编码
            String tenantDatasourceCode = TenantUtil.getTenantDatasourceCode(tenantSwitchInfo.getTenantCode());
            CurrentDataSourceContext.setDataSourceName(tenantDatasourceCode);
            if (log.isDebugEnabled()) {
                log.debug("多租户AOP--TenantDataSourceFilter--设置数据源为：" + tenantSwitchInfo.getTenantCode());
            }
        }
    }

    /**
     * 清空租户的数据源
     *
     * @author fengshuonan
     * @since 2025/5/4 18:30
     */
    private void clearTenantDataSource() {
        // 清理数据源信息
        CurrentDataSourceContext.clearDataSourceName();
    }

}