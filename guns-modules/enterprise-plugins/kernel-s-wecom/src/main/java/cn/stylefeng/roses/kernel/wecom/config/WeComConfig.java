package cn.stylefeng.roses.kernel.wecom.config;

import cn.stylefeng.roses.kernel.wecom.core.properties.WeComProperties;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * 企业微信自动配置
 *
 * @author fengshuonan
 * @since 2026/6/28 0:23
 */
@Configuration
public class WeComConfig {

    /**
     * 获取企业微信配置属性
     *
     * @author fengshuonan
     * @since 2026/6/28 0:23
     */
    @Bean
    @ConfigurationProperties(prefix = "ent.wecom")
    public WeComProperties weComProperties() {
        return new WeComProperties();
    }

}
