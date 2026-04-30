/*
 * Copyright [2020-2030] [https://www.stylefeng.cn]
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Guns采用APACHE LICENSE 2.0开源协议，您在使用过程中，需要注意以下几点：
 *
 * 1.请不要删除和修改根目录下的LICENSE文件。
 * 2.请不要删除和修改Guns源码头部的版权声明。
 * 3.请保留源码和相关描述文件的项目出处，作者声明等。
 * 4.分发源码时候，请注明软件出处 https://gitee.com/stylefeng/guns
 * 5.在修改包名，模块名称，项目代码等时，请注明软件出处 https://gitee.com/stylefeng/guns
 * 6.若您的项目无法满足以上几点，可申请商业授权
 */
package cn.stylefeng.roses.kernel.config.redis;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.util.ObjectUtil;
import cn.hutool.core.util.StrUtil;
import cn.stylefeng.roses.kernel.config.api.ConfigApi;
import cn.stylefeng.roses.kernel.config.api.exception.ConfigException;
import cn.stylefeng.roses.kernel.config.api.exception.enums.ConfigExceptionEnum;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.redis.connection.RedisStandaloneConfiguration;
import org.springframework.data.redis.connection.lettuce.LettuceClientConfiguration;
import org.springframework.data.redis.connection.lettuce.LettuceConnectionFactory;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.data.redis.core.ValueOperations;
import org.springframework.data.redis.serializer.StringRedisSerializer;

import java.time.Duration;
import java.util.*;

/**
 * 基于Redis的系统配置初始化
 * 改用Spring Boot默认的Lettuce客户端，兼容Spring Boot 3.x
 *
 * @author fengshuonan
 * @since 2021/10/3 21:18
 */
@Slf4j
public class RedisConfigContainer implements ConfigApi {

    private final RedisTemplate<String, String> redisTemplate;

    private final ValueOperations<String, String> valueOperations;

    private final String CONFIG_PREFIX = "SYS_CONFIG_CACHE:";

    /**
     * 构造方法【完全保留原来的参数】
     */
    public RedisConfigContainer(String redisHost, Integer redisPort, String redisPassword, Integer dbNumber) {
        // 设置默认值
        if (StrUtil.isEmpty(redisHost)) {
            redisHost = "localhost";
        }
        if (ObjectUtil.isEmpty(redisPort)) {
            redisPort = 6379;
        }
        if (StrUtil.isEmpty(redisPassword)) {
            redisPassword = null;
        }
        if (ObjectUtil.isEmpty(dbNumber)) {
            dbNumber = 0;
        }

        // ====================== Spring Boot 官方 Lettuce 连接工厂 ======================
        RedisStandaloneConfiguration configuration = new RedisStandaloneConfiguration();
        configuration.setHostName(redisHost);
        configuration.setPort(redisPort);
        configuration.setDatabase(dbNumber);
        if (StrUtil.isNotEmpty(redisPassword)) {
            configuration.setPassword(redisPassword);
        }

        // 连接池配置（和你原来的jedis参数保持一致）
        LettuceClientConfiguration clientConfig = LettuceClientConfiguration.builder()
                .commandTimeout(Duration.ofMillis(3000))
                .shutdownTimeout(Duration.ofMillis(100))
                .build();

        // 创建连接工厂
        LettuceConnectionFactory factory = new LettuceConnectionFactory(configuration, clientConfig);
        factory.afterPropertiesSet();

        // 初始化RedisTemplate
        this.redisTemplate = new RedisTemplate<>();
        redisTemplate.setConnectionFactory(factory);
        redisTemplate.setKeySerializer(new StringRedisSerializer());
        redisTemplate.setValueSerializer(new StringRedisSerializer());
        redisTemplate.afterPropertiesSet();

        this.valueOperations = redisTemplate.opsForValue();
    }

    @Override
    public void initConfig(Map<String, Object> configs) {
        if (configs == null || configs.size() == 0) {
            return;
        }
        for (Map.Entry<String, Object> stringObjectEntry : configs.entrySet()) {
            String key = stringObjectEntry.getKey();
            Object value = stringObjectEntry.getValue();
            if (value != null) {
                valueOperations.set(CONFIG_PREFIX + key, value.toString());
            }
        }
    }

    @Override
    public Map<String, Object> getAllConfigs() {
        Set<String> keys = Optional.ofNullable(redisTemplate.keys(CONFIG_PREFIX + "*")).orElse(new HashSet<>());
        HashMap<String, Object> result = new HashMap<>();
        if (ObjectUtil.isNotEmpty(keys)) {
            for (String key : keys) {
                result.put(key.substring(CONFIG_PREFIX.length()), valueOperations.get(key));
            }
        }
        return result;
    }

    @Override
    public Set<String> getAllConfigKeys() {
        Set<String> keys = Optional.ofNullable(redisTemplate.keys(CONFIG_PREFIX + "*")).orElse(new HashSet<>());
        Set<String> result = new HashSet<>();
        if (ObjectUtil.isNotEmpty(keys)) {
            for (String key : keys) {
                result.add(key.substring(CONFIG_PREFIX.length()));
            }
        }
        return result;
    }

    @Override
    public void putConfig(String key, Object value) {
        if (ObjectUtil.isNotEmpty(value)) {
            valueOperations.set(CONFIG_PREFIX + key, value.toString());
        }
    }

    @Override
    public void deleteConfig(String key) {
        if (ObjectUtil.isNotEmpty(key)) {
            redisTemplate.delete(CONFIG_PREFIX + key);
        }
    }

    @Override
    public <T> T getConfigValue(String configCode, Class<T> clazz) throws ConfigException {
        String configValue = valueOperations.get(CONFIG_PREFIX + configCode);
        if (ObjectUtil.isEmpty(configValue)) {
            throw new ConfigException(ConfigExceptionEnum.CONFIG_NOT_EXIST, configCode);
        } else {
            try {
                return Convert.convert(clazz, configValue);
            } catch (Exception e) {
                throw new ConfigException(ConfigExceptionEnum.CONVERT_ERROR, configCode, configValue, clazz.toString());
            }
        }
    }

    @Override
    public <T> T getConfigValueNullable(String configCode, Class<T> clazz) {
        String configValue = valueOperations.get(CONFIG_PREFIX + configCode);
        if (ObjectUtil.isEmpty(configValue)) {
            String format = StrUtil.format(ConfigExceptionEnum.CONFIG_NOT_EXIST.getUserTip(), configCode);
            log.warn(format);
            return null;
        } else {
            try {
                return Convert.convert(clazz, configValue);
            } catch (Exception e) {
                String format = StrUtil.format(ConfigExceptionEnum.CONVERT_ERROR.getUserTip(), configCode, configValue, clazz.toString());
                log.warn(format);
                return null;
            }
        }
    }

    @Override
    public <T> T getSysConfigValueWithDefault(String configCode, Class<T> clazz, T defaultValue) {
        T value = this.getConfigValueNullable(configCode, clazz);
        if (value == null) {
            return defaultValue;
        } else {
            return value;
        }
    }
}