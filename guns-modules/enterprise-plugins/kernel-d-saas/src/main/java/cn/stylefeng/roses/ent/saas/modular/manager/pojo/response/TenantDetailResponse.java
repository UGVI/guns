package cn.stylefeng.roses.ent.saas.modular.manager.pojo.response;

import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantLink;
import cn.stylefeng.roses.kernel.file.api.format.FileUrlFormatProcess;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.annotation.SimpleFieldFormat;
import lombok.Data;

import java.util.Date;
import java.util.List;

/**
 * 租户的详细信息
 *
 * @author fengshuonan
 * @since 2025/5/9 18:13
 */
@Data
public class TenantDetailResponse {

    /**
     * 主键id
     */
    @ChineseDescription("主键id")
    private Long tenantId;

    /**
     * 租户唯一标识
     */
    @ChineseDescription("租户唯一标识")
    private String tenantCode;

    /**
     * 租户名称
     */
    @ChineseDescription("租户名称")
    private String tenantName;

    /**
     * 租户logo，存储文件id
     */
    @ChineseDescription("租户logo，存储文件id")
    @SimpleFieldFormat(processClass = FileUrlFormatProcess.class)
    private Long tenantLogo;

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

    /**
     * 注册邮箱
     */
    @ChineseDescription("注册邮箱")
    private String email;

    /**
     * 安全手机（注册时的手机号）
     */
    @ChineseDescription("安全手机（注册时的手机号）")
    private String safePhone;

    /**
     * 租户状态：1-启用，2-禁用，3-准备删除
     */
    @ChineseDescription("租户状态：1-启用，2-禁用，3-准备删除")
    private Integer statusFlag;

    /**
     * 激活状态：Y-已激活，N-未激活
     */
    @ChineseDescription("激活状态：Y-已激活，N-未激活")
    private String activeFlag;

    /**
     * 租户生效时间
     */
    @ChineseDescription("租户生效时间")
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
    private String permanentFlag;

    /**
     * 数据隔离方式：1-租户id隔离，2-数据库分离
     */
    @ChineseDescription("数据隔离方式：1-租户id隔离，2-数据库分离")
    private Integer dataMode;

    /**
     * 计划清空数据的时间
     */
    @ChineseDescription("计划清空数据的时间")
    private Date scheduledDeletionTime;

    /**
     * 创建时间
     */
    @ChineseDescription("创建时间")
    private Date createTime;

    /**
     * 更新时间
     */
    @ChineseDescription("更新时间")
    private Date updateTime;

    //-------------------------------统计信息-------------------------------

    /**
     * 租户下的开通用户数量
     */
    @ChineseDescription("租户下的开通用户数量")
    private Long tenantUserCount;

    /**
     * 租户下的开通的组织机构数量
     */
    @ChineseDescription("租户下的开通的组织机构数量")
    private Long tenantOrgCount;

    //-------------------------------功能包-------------------------------

    /**
     * 租户绑定的功能包
     */
    @ChineseDescription("租户绑定的功能包")
    private List<TenantLink> tenantLinkList;

    //-------------------------------jdbc连接信息（如果绑定的是数据库隔离的方式）-------------------------------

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

}
