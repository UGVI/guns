package cn.stylefeng.roses.kernel.saas.starter;

import cn.stylefeng.roses.ent.saas.sdk.filter.TenantDataSourceFilter;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * SaaS的自动配置
 *
 * @author fengshuonan
 * @date 2021/2/18 14:01
 */
@Configuration
public class GunsSaasAutoConfiguration {

    /**
     * 租户的过滤器
     *
     * @author fengshuonan
     * @since 2025/5/4 18:53
     */
    @Bean
    public TenantDataSourceFilter tenantDataSourceFilter() {
        return new TenantDataSourceFilter();
    }

    /**
     * 租户过滤器装配
     *
     * @author fengshuonan
     * @since 2025/5/4 18:54
     */
    @Bean
    public FilterRegistrationBean<TenantDataSourceFilter> tenantDataSourceFilterFilterRegistrationBean() {
        FilterRegistrationBean<TenantDataSourceFilter> registrationBean = new FilterRegistrationBean<>();
        registrationBean.setFilter(tenantDataSourceFilter());
        registrationBean.addUrlPatterns("/*");
        return registrationBean;
    }

}
