package cn.stylefeng.roses.kernel.wecom.core.constants;

/**
 * 企业微信 OpenAPI 地址与公共常量
 * <p>
 * 官方文档：https://developer.work.weixin.qq.com/document/
 * <p>
 * URL 占位符说明：{@code %s} 由 {@link cn.stylefeng.roses.kernel.wecom.core.client.impl.WeComApiClientImpl} 通过 {@code String.format} 填充。
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
public final class WeComApiConstants {

    /**
     * 企业微信 API 根地址
     */
    public static final String BASE_URL = "https://qyapi.weixin.qq.com";

    /**
     * 获取 access_token
     * <p>
     * 文档：获取 access_token
     * <p>
     * 请求方式：GET
     * <p>
     * 占位符：{@code corpid} 企业ID，{@code corpsecret} 应用密钥
     */
    public static final String GET_ACCESS_TOKEN_URL = BASE_URL + "/cgi-bin/gettoken?corpid=%s&corpsecret=%s";

    /**
     * 通过 OAuth 授权 code 获取访问用户身份
     * <p>
     * 文档：获取访问用户身份（网页授权登录）
     * <p>
     * 请求方式：GET
     * <p>
     * 占位符：{@code access_token} 调用凭证，{@code code} 前端扫码/授权后获得的临时授权码
     */
    public static final String GET_USER_INFO_URL = BASE_URL + "/cgi-bin/user/getuserinfo?access_token=%s&code=%s";

    /**
     * 读取成员详情
     * <p>
     * 文档：读取成员
     * <p>
     * 请求方式：GET
     * <p>
     * 占位符：{@code access_token} 调用凭证，{@code userid} 成员 UserID
     */
    public static final String GET_USER_DETAIL_URL = BASE_URL + "/cgi-bin/user/get?access_token=%s&userid=%s";

    /**
     * 获取部门列表（含名称、负责人等完整字段）
     * <p>
     * 文档：https://developer.work.weixin.qq.com/document/path/90208
     * <p>
     * 请求方式：GET，可选参数 {@code id} 指定根部门递归拉取（当前未拼接，默认全量）
     * <p>
     * 占位符：{@code access_token} 调用凭证
     * <p>
     * 注意：官方提示该接口性能较低；超大规模组织（如 2 万+ 部门）建议改用
     * {@code /cgi-bin/department/simplelist} + 单个部门详情接口。
     */
    public static final String GET_DEPARTMENT_LIST_URL = BASE_URL + "/cgi-bin/department/list?access_token=%s";

    /**
     * 获取成员 ID 列表（分页）
     * <p>
     * 文档：https://developer.work.weixin.qq.com/document/path/96067
     * <p>
     * 请求方式：POST，请求体 {@code {"cursor":"","limit":n}}
     * <p>
     * 占位符：{@code access_token} 调用凭证
     */
    public static final String GET_USER_ID_LIST_URL = BASE_URL + "/cgi-bin/user/list_id?access_token=%s";

    /**
     * 获取部门成员详情
     * <p>
     * 文档：获取部门成员详情
     * <p>
     * 请求方式：GET
     * <p>
     * 占位符：{@code access_token} 调用凭证，{@code department_id} 企微部门 id
     * <p>
     * {@code fetch_child=0}：仅拉取本部门直属成员，不含子部门成员
     */
    public static final String GET_DEPARTMENT_USER_URL = BASE_URL + "/cgi-bin/user/list?access_token=%s&department_id=%s&fetch_child=0";

    /**
     * 企业微信 API 并发限流错误码
     * <p>
     * 触发后 {@link cn.stylefeng.roses.kernel.wecom.core.client.impl.WeComApiClientImpl} 会指数退避重试；
     * 线程池并发见 {@code ent.wecom.thread-pool} 配置。
     */
    public static final int RATE_LIMIT_ERRCODE = 45033;

    private WeComApiConstants() {
    }

}
