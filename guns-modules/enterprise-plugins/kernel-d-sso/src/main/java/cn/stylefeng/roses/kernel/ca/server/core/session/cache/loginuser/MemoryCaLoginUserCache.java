package cn.stylefeng.roses.kernel.ca.server.core.session.cache.loginuser;

import cn.hutool.cache.impl.TimedCache;
import cn.stylefeng.roses.kernel.ca.api.constants.CaServerConstants;
import cn.stylefeng.roses.kernel.ca.api.pojo.sso.CaLoginUser;
import cn.stylefeng.roses.kernel.cache.memory.AbstractMemoryCacheOperator;

/**
 * 基于内存的登录用户缓存
 * <p>
 * key：    CAID
 * value：  CAID对用的用户登录信息
 *
 * @author fengshuonan
 * @date 2020/12/24 19:16
 */
public class MemoryCaLoginUserCache extends AbstractMemoryCacheOperator<CaLoginUser> {

    public MemoryCaLoginUserCache(TimedCache<String, CaLoginUser> timedCache) {
        super(timedCache);
    }

    @Override
    public String getCommonKeyPrefix() {
        return CaServerConstants.CA_USER_TOKEN_CACHE_PREFIX;
    }

}
