package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import jakarta.validation.constraints.NotNull;
import lombok.Data;
import lombok.EqualsAndHashCode;

import java.util.List;

/**
 * 租户初始化日志封装类
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class TenantInitLogRequest extends BaseRequest {

    /**
     * 主键id
     */
    @NotNull(message = "主键id不能为空", groups = {edit.class, delete.class})
    @ChineseDescription("主键id")
    private Long id;

    /**
     * 租户id
     */
    @NotNull(message = "租户id不能为空", groups = {add.class, edit.class})
    @ChineseDescription("租户id")
    private Long tenantId;

    /**
     * 租户初始化状态：1-进行中，2-完成，3-异常
     */
    @ChineseDescription("租户初始化状态：1-进行中，2-完成，3-异常")
    private Integer tenantInitStatus;

    /**
     * 初始化的开始时间
     */
    @ChineseDescription("初始化的开始时间")
	private String beginTime;

    /**
     * 初始化的结束时间
     */
    @ChineseDescription("初始化的结束时间")
	private String entTime;

    /**
     * 初始化过程中的异常日志
     */
    @ChineseDescription("初始化过程中的异常日志")
    private String errorLog;

    /**
     * 批量删除用的id集合
     */
    @NotNull(message = "批量删除id集合不能为空", groups = batchDelete.class)
    @ChineseDescription("批量删除用的id集合")
    private List<Long> batchDeleteIdList;

}