package cn.stylefeng.guns.gateway.core.consumer;

import cn.stylefeng.roses.kernel.auth.api.remote.CheckPermissionApi;
import org.springframework.cloud.openfeign.FeignClient;

/**
 * 权限校验的消费者
 *
 * @author fengshuonan
 * @since 2023/8/7 23:04
 */
@FeignClient(name = "guns")
public interface CheckPermissionConsumer extends CheckPermissionApi {

}


