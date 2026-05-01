package cn.stylefeng.roses.ent.saas.modular.manager.entity;

import cn.stylefeng.roses.kernel.db.api.pojo.entity.BaseExpandFieldEntity;
import cn.stylefeng.roses.kernel.file.api.format.FileUrlFormatProcess;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.annotation.SimpleFieldFormat;
import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 租户信息实例类
 *
 * @author fengshuonan
 * @date 2023/08/30 17:04
 */
@TableName(value = "ent_tenant", autoResultMap = true)
@Data
@EqualsAndHashCode(callSuper = true)
public class Tenant extends BaseExpandFieldEntity {

    /**
     * 主键id
     */
    @TableId(value = "tenant_id", type = IdType.ASSIGN_ID)
    @ChineseDescription("主键id")
    private Long tenantId;

    /**
     * 租户唯一标识
     */
    @TableField("tenant_code")
    @ChineseDescription("租户唯一标识")
    private String tenantCode;

    /**
     * 租户名称
     */
    @TableField("tenant_name")
    @ChineseDescription("租户名称")
    private String tenantName;

    /**
     * 租户logo，存储文件id
     */
    @TableField("tenant_logo")
    @ChineseDescription("租户logo，存储文件id")
    @SimpleFieldFormat(processClass = FileUrlFormatProcess.class)
    private Long tenantLogo;

    /**
     * 公司名称
     */
    @TableField("company_name")
    @ChineseDescription("公司名称")
    private String companyName;

    /**
     * 公司地址
     */
    @TableField("company_address")
    @ChineseDescription("公司地址")
    private String companyAddress;

    /**
     * 统一社会信用代码
     */
    @TableField("company_social_code")
    @ChineseDescription("统一社会信用代码")
    private String companySocialCode;

    /**
     * 注册邮箱
     */
    @TableField("email")
    @ChineseDescription("注册邮箱")
    private String email;

    /**
     * 安全手机（注册时的手机号）
     */
    @TableField("safe_phone")
    @ChineseDescription("安全手机（注册时的手机号）")
    private String safePhone;

    /**
     * 租户状态：1-启用，2-禁用，3-准备删除
     */
    @TableField("status_flag")
    @ChineseDescription("租户状态：1-启用，2-禁用，3-准备删除")
    private Integer statusFlag;

    /**
     * 激活状态：Y-已激活，N-未激活
     */
    @TableField("active_flag")
    @ChineseDescription("激活状态：Y-已激活，N-未激活")
    private String activeFlag;

    /**
     * 租户生效时间
     */
    @TableField("active_date")
    @ChineseDescription("租户生效时间")
    private Date activeDate;

    /**
     * 租户到期时间
     */
    @TableField(value = "expire_date", updateStrategy = FieldStrategy.ALWAYS)
    @ChineseDescription("租户到期时间")
    private Date expireDate;

    /**
     * 是否为永久期限：Y-永久，N-非永久
     */
    @TableField("permanent_flag")
    @ChineseDescription("是否为永久期限：Y-永久，N-非永久")
    private String permanentFlag;

    /**
     * 租户注册时候的超级密码
     */
    @TableField("password")
    @ChineseDescription("租户注册时候的超级密码")
    private String password;

    /**
     * 租户注册时候的超级密码盐
     */
    @TableField("password_salt")
    @ChineseDescription("租户注册时候的超级密码盐")
    private String passwordSalt;

    /**
     * 数据隔离方式：1-租户id隔离，2-数据库分离
     */
    @TableField("data_mode")
    @ChineseDescription("数据隔离方式：1-租户id隔离，2-数据库分离")
    private Integer dataMode;

    /**
     * 计划清空数据的时间
     */
    @TableField(value = "scheduled_deletion_time", updateStrategy = FieldStrategy.ALWAYS)
    @ChineseDescription("计划清空数据的时间")
    private Date scheduledDeletionTime;

    //-------------------------------非实体字段-------------------------------
    //-------------------------------非实体字段-------------------------------
    //-------------------------------非实体字段-------------------------------

    /**
     * 租户初始化状态：1-进行中，2-完成，3-异常
     */
    @TableField(exist = false)
    @ChineseDescription("租户初始化状态：1-进行中，2-完成，3-异常")
    private Integer tenantInitStatus;

    /**
     * 初始化未完成的失败原因
     */
    @TableField(exist = false)
    @ChineseDescription("初始化未完成的失败原因")
    private String initErrorLog;

}
