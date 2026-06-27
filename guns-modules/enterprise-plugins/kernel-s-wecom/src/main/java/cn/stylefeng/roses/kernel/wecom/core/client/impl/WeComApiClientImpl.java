package cn.stylefeng.roses.kernel.wecom.core.client.impl;

import cn.stylefeng.roses.kernel.wecom.core.client.WeComApiClient;
import cn.stylefeng.roses.kernel.wecom.core.constants.WeComApiConstants;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.*;
import com.alibaba.fastjson.JSON;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

/**
 * 企业微信 OpenAPI 客户端实现
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@Component
public class WeComApiClientImpl implements WeComApiClient {

    /**
     * 45033 限流时最大重试次数
     */
    private static final int MAX_RETRIES = 3;

    /**
     * 响应体日志最大长度，超出部分截断（2 万+ 部门等场景避免日志刷屏）
     */
    private static final int LOG_RESPONSE_MAX_LENGTH = 512;

    private final RestTemplate restTemplate = new RestTemplate();

    @Override
    public WeComAccessTokenResponse getAccessToken(String corpId, String corpSecret) {
        String url = String.format(WeComApiConstants.GET_ACCESS_TOKEN_URL, corpId, corpSecret);
        return JSON.parseObject(get(url), WeComAccessTokenResponse.class);
    }

    @Override
    public WeComUserDetailResponse getUserInfoByCode(String accessToken, String code) {
        String url = String.format(WeComApiConstants.GET_USER_INFO_URL, accessToken, code);
        return JSON.parseObject(get(url), WeComUserDetailResponse.class);
    }

    @Override
    public WeComDepartmentListResponse listDepartments(String accessToken) {
        String url = String.format(WeComApiConstants.GET_DEPARTMENT_LIST_URL, accessToken);
        return JSON.parseObject(get(url), WeComDepartmentListResponse.class);
    }

    @Override
    public WeComUserIdListResponse listUserIds(String accessToken, String cursor, int limit) {
        String url = String.format(WeComApiConstants.GET_USER_ID_LIST_URL, accessToken);
        String body = String.format("{\"cursor\":\"%s\",\"limit\":%d}", cursor, limit);
        return JSON.parseObject(post(url, body), WeComUserIdListResponse.class);
    }

    /**
     * 获取部门成员详情，遇到 45033 限流时指数退避重试
     */
    @Override
    public WeComDeptUserListResponse listDepartmentUsers(String accessToken, String departmentId, String departmentName) {
        String url = String.format(WeComApiConstants.GET_DEPARTMENT_USER_URL, accessToken, departmentId);
        String result = null;
        for (int retry = 1; retry <= MAX_RETRIES; retry++) {
            result = get(url);
            WeComDeptUserListResponse tempResponse = JSON.parseObject(result, WeComDeptUserListResponse.class);
            if (tempResponse.getErrcode() != null && tempResponse.getErrcode() == WeComApiConstants.RATE_LIMIT_ERRCODE) {
                if (retry < MAX_RETRIES) {
                    long waitTime = (long) Math.pow(2, retry) * 1000;
                    log.warn("企业微信部门[{}]触发限流(45033)，第{}次重试，等待{}ms", departmentName, retry, waitTime);
                    sleep(waitTime);
                    continue;
                }
                log.error("企业微信部门[{}]重试{}次后仍限流，跳过该部门", departmentName, MAX_RETRIES);
                return tempResponse;
            }
            break;
        }
        return JSON.parseObject(result, WeComDeptUserListResponse.class);
    }

    private String get(String url) {
        log.info("企业微信接口GET请求，url={}", url);
        String result = restTemplate.getForObject(url, String.class);
        if (log.isInfoEnabled()) {
            log.info("企业微信接口GET响应，{}", formatLogContent(result));
        }
        return result;
    }

    private String post(String url, String body) {
        log.info("企业微信接口POST请求，url={}，body={}", url, body);
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_JSON);
        HttpEntity<String> entity = new HttpEntity<>(body, headers);
        String result = restTemplate.postForObject(url, entity, String.class);
        if (log.isInfoEnabled()) {
            log.info("企业微信接口POST响应，{}", formatLogContent(result));
        }
        return result;
    }

    /**
     * 格式化日志内容：过长时截断，仅做一次 length 判断，无 JSON 解析
     *
     * @param content 原始响应字符串
     * @author fengshuonan
     * @since 2026/06/28
     */
    private static String formatLogContent(String content) {
        if (content == null) {
            return "null";
        }
        int totalLength = content.length();
        if (totalLength <= LOG_RESPONSE_MAX_LENGTH) {
            return content;
        }
        return content.substring(0, LOG_RESPONSE_MAX_LENGTH)
                + "...(truncated, total=" + totalLength + " chars)";
    }

    private void sleep(long millis) {
        try {
            Thread.sleep(millis);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
        }
    }

}
