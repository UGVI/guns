package cn.stylefeng.roses.kernel.wecom.core.client;

import cn.stylefeng.roses.kernel.wecom.core.pojo.response.*;

/**
 * 企业微信 OpenAPI 客户端
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
public interface WeComApiClient {

    /**
     * 获取 access_token
     *
     * @param corpId     企业ID
     * @param corpSecret 应用密钥
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComAccessTokenResponse getAccessToken(String corpId, String corpSecret);

    /**
     * 通过扫码 code 获取用户信息
     *
     * @param accessToken 企微 access_token
     * @param code        扫码授权码
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComUserDetailResponse getUserInfoByCode(String accessToken, String code);

    /**
     * 获取部门列表
     *
     * @param accessToken 企微 access_token
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComDepartmentListResponse listDepartments(String accessToken);

    /**
     * 获取成员 id 列表
     *
     * @param accessToken 企微 access_token
     * @param cursor      分页游标
     * @param limit       每页条数
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComUserIdListResponse listUserIds(String accessToken, String cursor, int limit);

    /**
     * 获取部门成员详情（含 45033 限流重试）
     *
     * @param accessToken    企微 access_token
     * @param departmentId   企微部门 id
     * @param departmentName 部门名称（日志用）
     * @author fengshuonan
     * @since 2026/06/27
     */
    WeComDeptUserListResponse listDepartmentUsers(String accessToken, String departmentId, String departmentName);

}
