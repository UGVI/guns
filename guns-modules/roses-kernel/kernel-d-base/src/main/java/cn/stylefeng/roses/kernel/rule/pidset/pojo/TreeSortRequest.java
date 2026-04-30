package cn.stylefeng.roses.kernel.rule.pidset.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.math.BigDecimal;

/**
 * 通用树排序的请求
 *
 * @author fengshuonan
 * @since 2025/12/8 16:10
 */
@Data
public class TreeSortRequest {

    /**
     * 节点主键
     */
    @ChineseDescription("节点主键")
    @NotNull(message = "节点主键不能为空")
    private Long nodeId;

    /**
     * 节点父ID
     */
    @ChineseDescription("节点父ID")
    @NotNull(message = "节点父ID不能为空")
    private Long nodePid;

    /**
     * 节点排序
     */
    @ChineseDescription("节点排序")
    @NotNull(message = "节点排序不能为空")
    private BigDecimal nodeSort;

}
