package cn.stylefeng.roses.kernel.ca.api.business;

import cn.stylefeng.roses.kernel.ca.api.pojo.external.AccountInfo;

/**
 * 账号相关的操作api，调用业务系统的表
 *
 * @author fengshuonan
 * @date 2021/2/24 10:07
 */
public interface CaAccountApi {

    /**
     * 通过账号获取账号信息详情
     *
     * @author fengshuonan
     * @date 2021/2/24 10:54
     */
    AccountInfo getAccountInfo(String account);

}
