package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantLinkRequest;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.validator.api.validators.unique.TableUniqueValue;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 新增租户的请求
 *
 * @author fengshuonan
 * @since 2025/5/4 0:18
 */
@Data
public class TenantAddRequest {

    //-------------------------------租户基本信息-------------------------------

    /**
     * 租户logo，存储文件id
     */
    @ChineseDescription("租户logo，存储文件id")
    @NotNull(message = "租户logo不能为空")
    private Long tenantLogo;

    /**
     * 租户名称
     */
    @NotBlank(message = "租户名称不能为空")
    @ChineseDescription("租户名称")
    @TableUniqueValue(message = "租户名称已经存在，请更换租户名称",
            tableName = "ent_tenant",
            columnName = "tenant_name",
            idFieldName = "tenant_id",
            excludeLogicDeleteItems = true)
    private String tenantName;

    /**
     * 租户唯一标识
     */
    @NotBlank(message = "租户唯一标识不能为空")
    @ChineseDescription("租户唯一标识")
    @TableUniqueValue(message = "租户唯一标识已经存在，请更换租户编码",
            tableName = "ent_tenant",
            columnName = "tenant_code",
            idFieldName = "tenant_id",
            excludeLogicDeleteItems = true)
    private String tenantCode;

    /**
     * 注册邮箱
     */
    @NotBlank(message = "注册邮箱不能为空")
    @ChineseDescription("注册邮箱")
    private String email;

    /**
     * 安全手机（注册时的手机号）
     */
    @NotBlank(message = "安全手机（注册时的手机号）不能为空")
    @ChineseDescription("安全手机（注册时的手机号）")
    private String safePhone;

    /**
     * 密码
     */
    @NotBlank(message = "密码，不能为空")
    @ChineseDescription("密码")
    private String password;

    //-------------------------------公司信息-------------------------------

    /**
     * 公司名称
     */
    @ChineseDescription("公司名称")
    private String companyName;

    /**
     * 公司地址
     */
    @ChineseDescription("公司地址")
    private String companyAddress;

    /**
     * 统一社会信用代码
     */
    @ChineseDescription("统一社会信用代码")
    private String companySocialCode;

    //-------------------------------租户的功能和状态信息-------------------------------

    /**
     * 租户状态：1-启用，2-禁用，3-准备删除
     */
    @NotNull(message = "租户状态不能为空")
    @ChineseDescription("租户状态：1-启用，2-禁用，3-准备删除")
    private Integer statusFlag;

    /**
     * 租户开通时间
     */
    @ChineseDescription("租户生效时间")
    @NotNull(message = "租户生效时间不能为空")
    private Date activeDate;

    /**
     * 租户到期时间
     */
    @ChineseDescription("租户到期时间")
    private Date expireDate;

    /**
     * 是否为永久期限：Y-永久，N-非永久
     */
    @ChineseDescription("是否为永久期限：Y-永久，N-非永久")
    @NotNull(message = "是否为永久期限不能为空")
    private String permanentFlag;

    /**
     * 租户和功能的绑定
     */
    @ChineseDescription("租户和功能的绑定")
    @NotEmpty(message = "租户和功能的绑定不能为空")
    private List<TenantLinkRequest> tenantLinkList;

    //-------------------------------数据源相关-------------------------------

    /**
     * 数据隔离方式：1-租户id隔离，2-数据库分离
     */
    @ChineseDescription("数据隔离方式：1-租户id隔离，2-数据库分离")
    @NotNull(message = "数据隔离方式不能为空")
    private Integer dataMode;

    /**
     * 数据源选择：1-当前数据源，2-其他数据源
     */
    @ChineseDescription("数据源选择：1-当前数据源，2-其他数据源")
    private Integer dataSourceType;

    /**
     * 数据库类型：直接传递class名称
     */
    @ChineseDescription("数据库类型：直接传递class名称")
    private String jdbcClass;

    /**
     * JDBC账号
     */
    @ChineseDescription("JDBC账号")
    private String jdbcAccount;

    /**
     * JDBC密码
     */
    @ChineseDescription("JDBC密码")
    private String jdbcPassword;

    /**
     * JDBC链接URL
     */
    @ChineseDescription("JDBC链接URL")
    private String jdbcUrl;

    //-------------------------------其他字段-------------------------------

    /**
     * 拓展字段
     */
    @ChineseDescription("拓展字段")
    private String expandField;

}
