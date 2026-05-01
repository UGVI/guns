package cn.stylefeng.roses.kernel.ca.server.core.session.cache.clienttoken;

import cn.hutool.cache.impl.TimedCache;
import cn.stylefeng.roses.kernel.ca.api.constants.CaServerConstants;
import cn.stylefeng.roses.kernel.ca.api.pojo.CaClientInfo;
import cn.stylefeng.roses.kernel.cache.memory.AbstractMemoryCacheOperator;

import java.util.Set;

/**
 * 基于内存的客户端Token集合，本缓存为了存用户一次登录后，单点过的所有业务系统的token
 * <p>
 * key：   CAID，用户单点成功的后在单点服务器的唯一标识
 * value： 用户所有在业务端单点的token，一般这个缓存是用在单点退出时候清除业务缓存
 *
 * @author fengshuonan
 * @date 2022/5/20 9:56
 */
public class MemoryClientTokenCache extends AbstractMemoryCacheOperator<Set<CaClientInfo>> {

    public MemoryClientTokenCache(TimedCache<String, Set<CaClientInfo>> timedCache) {
        super(timedCache);
    }

    @Override
    public String getCommonKeyPrefix() {
        return CaServerConstants.CA_CLIENT_TOKEN_CACHE_PREFIX;
    }

}
