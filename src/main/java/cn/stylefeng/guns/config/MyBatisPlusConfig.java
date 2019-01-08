package cn.stylefeng.guns.config;

import cn.stylefeng.guns.core.metadata.GunsMpFieldHandler;
import com.baomidou.mybatisplus.core.handlers.MetaObjectHandler;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.Primary;
import org.springframework.transaction.annotation.EnableTransactionManagement;

@EnableTransactionManagement
@Configuration
public class MyBatisPlusConfig {

    /**
     * 自动填充mybatis插件
     * */
    @Bean
    @Primary
    public MetaObjectHandler metaObjectHandler() {
        return new GunsMpFieldHandler();
    }
}
