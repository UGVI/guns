package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantLinkRequest;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 编辑租户的请求参数
 *
 * @author fengshuonan
 * @since 2025/5/5 10:17
 */
@Data
public class TenantEditRequest {

    /**
     * 租户id
     */
    @ChineseDescription("租户id")
    @NotNull(message = "租户id不能为空")
    private Long tenantId;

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
    private String tenantName;

    /**
     * 安全手机（注册时的手机号）
     */
    @NotBlank(message = "安全手机（注册时的手机号）不能为空")
    @ChineseDescription("安全手机（注册时的手机号）")
    private String safePhone;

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

}
