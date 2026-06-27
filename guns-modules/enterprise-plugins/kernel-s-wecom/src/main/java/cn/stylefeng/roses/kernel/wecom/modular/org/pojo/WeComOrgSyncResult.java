package cn.stylefeng.roses.kernel.wecom.modular.org.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 企业微信部门同步汇总结果
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Data
public class WeComOrgSyncResult {

    /**
     * 企微部门总数
     */
    @ChineseDescription("企微部门总数")
    private Integer totalCount;

    /**
     * 新增数量
     */
    @ChineseDescription("新增数量")
    private Integer createdCount;

    /**
     * 更新数量
     */
    @ChineseDescription("更新数量")
    private Integer updatedCount;

    /**
     * 无变化数量
     */
    @ChineseDescription("无变化数量")
    private Integer unchangedCount;

    /**
     * 恢复数量
     */
    @ChineseDescription("恢复数量")
    private Integer restoredCount;

    /**
     * 软删除数量
     */
    @ChineseDescription("软删除数量")
    private Integer removedCount;

}
