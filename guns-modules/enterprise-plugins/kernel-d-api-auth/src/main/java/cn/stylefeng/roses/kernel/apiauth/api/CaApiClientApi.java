package cn.stylefeng.roses.kernel.apiauth.api;

/**
 * api客户端的接口
 *
 * @author fengshuonan
 * @date 2023/3/29 19:17
 */
public interface CaApiClientApi {

    /**
     * 获取ApiClient的名称
     *
     * @param caApiClientId 客户端id
     * @return ApiClient的名称
     * @author fengshuonan
     * @date 2023/3/29 19:18
     */
    String getCaApiClientName(Long caApiClientId);

}
