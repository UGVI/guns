package cn.stylefeng.roses.kernel.wecom.modular.org.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 企业微信部门同步 SSE 事件
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Data
public class WeComOrgSyncEvent {

    /**
     * 事件类型编码，见 WeComOrgSyncEventTypeEnum
     */
    @ChineseDescription("事件类型编码")
    private Integer eventType;

    /**
     * 事件描述
     */
    @ChineseDescription("事件描述")
    private String message;

    /**
     * 当前进度（从 1 开始）
     */
    @ChineseDescription("当前进度")
    private Integer current;

    /**
     * 总进度
     */
    @ChineseDescription("总进度")
    private Integer total;

    /**
     * 附加数据（部门明细、汇总结果等）
     */
    @ChineseDescription("附加数据")
    private Object data;

}
