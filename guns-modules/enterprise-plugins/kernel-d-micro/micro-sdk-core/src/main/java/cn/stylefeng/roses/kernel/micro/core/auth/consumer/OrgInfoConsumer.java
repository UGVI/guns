package cn.stylefeng.roses.kernel.micro.core.auth.consumer;

import cn.stylefeng.roses.kernel.sys.api.remote.OrgInfoRemoteApi;
import org.springframework.cloud.openfeign.FeignClient;

/**
 * 组织机构信息的消费者
 *
 * @author fengshuonan
 * @since 2023/8/7 23:57
 */
@FeignClient(name = "guns", contextId = "orgInfoConsumer")
public interface OrgInfoConsumer extends OrgInfoRemoteApi {

}
