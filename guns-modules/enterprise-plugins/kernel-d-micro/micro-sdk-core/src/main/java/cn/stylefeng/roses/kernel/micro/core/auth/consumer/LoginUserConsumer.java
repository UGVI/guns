package cn.stylefeng.roses.kernel.micro.core.auth.consumer;

import cn.stylefeng.roses.kernel.auth.api.loginuser.api.LoginUserRemoteApi;
import org.springframework.cloud.openfeign.FeignClient;

/**
 * 当前登录用户相关的远程调用
 *
 * @author fengshuonan
 * @date 2021/9/29 12:04
 */
@FeignClient(name = "guns", contextId = "loginUserConsumer")
public interface LoginUserConsumer extends LoginUserRemoteApi {

}


