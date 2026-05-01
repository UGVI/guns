package cn.stylefeng.guns.gateway.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import feign.codec.Encoder;
import org.springframework.beans.factory.ObjectFactory;
import org.springframework.boot.autoconfigure.http.HttpMessageConverters;
import org.springframework.cloud.openfeign.support.SpringEncoder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.converter.json.MappingJackson2HttpMessageConverter;

import java.text.SimpleDateFormat;

/**
 * Feign单独配置
 *
 * @author fengshuonan
 * @since 2023/8/9 23:36
 */
@Configuration
public class FeignConfiguration {

    /**
     * feign请求响应的解析器
     *
     * @author fengshuonan
     * @since 2023/8/9 0:21
     */
    @Bean
    public HttpMessageConverters messageConverters() {
        ObjectMapper objectMapper = new ObjectMapper();
        objectMapper.setDateFormat(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss"));
        MappingJackson2HttpMessageConverter mappingJackson2HttpMessageConverter = new MappingJackson2HttpMessageConverter(objectMapper);
        return new HttpMessageConverters(mappingJackson2HttpMessageConverter);
    }

    /**
     * feign的编码配置
     *
     * @author fengshuonan
     * @date 2021/8/26 17:39
     */
    @Bean
    public Encoder feignEncoder() {
        ObjectMapper objectMapper = new ObjectMapper();
        objectMapper.setDateFormat(new SimpleDateFormat("yyyy-MM-dd HH:mm:ss"));
        MappingJackson2HttpMessageConverter mappingJackson2HttpMessageConverter = new MappingJackson2HttpMessageConverter(objectMapper);
        ObjectFactory<HttpMessageConverters> httpMessageConvertersHttpMessageConverter = () -> new HttpMessageConverters(
                mappingJackson2HttpMessageConverter);
        return new SpringEncoder(httpMessageConvertersHttpMessageConverter);
    }

}
