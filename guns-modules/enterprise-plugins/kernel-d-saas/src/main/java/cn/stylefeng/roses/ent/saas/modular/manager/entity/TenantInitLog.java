package cn.stylefeng.roses.ent.saas.modular.manager.entity;

import cn.stylefeng.roses.kernel.db.api.pojo.entity.BaseEntity;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.Date;

/**
 * 租户初始化日志实例类
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
@TableName("ent_tenant_init_log")
@Data
@EqualsAndHashCode(callSuper = true)
public class TenantInitLog extends BaseEntity {

    /**
     * 主键id
     */
    @TableId(value = "id", type = IdType.ASSIGN_ID)
    @ChineseDescription("主键id")
    private Long id;

    /**
     * 租户id
     */
    @TableField(value = "tenant_id")
    @ChineseDescription("租户id")
    private Long tenantId;

    /**
     * 租户初始化状态：1-进行中，2-完成，3-异常
     */
    @TableField("tenant_init_status")
    @ChineseDescription("租户初始化状态：1-进行中，2-完成，3-异常")
    private Integer tenantInitStatus;

    /**
     * 初始化的开始时间
     */
    @TableField("begin_time")
    @ChineseDescription("初始化的开始时间")
    private Date beginTime;

    /**
     * 初始化的结束时间
     */
    @TableField("ent_time")
    @ChineseDescription("初始化的结束时间")
    private Date entTime;

    /**
     * 初始化过程中的异常日志
     */
    @TableField("error_log")
    @ChineseDescription("初始化过程中的异常日志")
    private String errorLog;

}