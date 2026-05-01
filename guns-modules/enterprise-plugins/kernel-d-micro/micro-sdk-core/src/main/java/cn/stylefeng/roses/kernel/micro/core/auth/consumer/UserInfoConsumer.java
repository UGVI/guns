package cn.stylefeng.roses.kernel.micro.core.auth.consumer;

import cn.stylefeng.roses.kernel.sys.api.remote.UserInfoRemoteApi;
import org.springframework.cloud.openfeign.FeignClient;

/**
 * 用户信息的消费者
 *
 * @author fengshuonan
 * @since 2023/8/7 23:57
 */
@FeignClient(name = "guns", contextId = "userInfoConsumer")
public interface UserInfoConsumer extends UserInfoRemoteApi {

}
