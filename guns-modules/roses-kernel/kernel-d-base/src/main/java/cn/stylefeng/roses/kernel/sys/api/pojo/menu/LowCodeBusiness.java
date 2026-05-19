package cn.stylefeng.roses.kernel.sys.api.pojo.menu;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 低代码的业务选择返回
 *
 * @author fengshuonan
 * @since 2026/5/19 11:01
 */
@Data
public class LowCodeBusiness {

    /**
     * 低代码渲染类型
     */
    @ChineseDescription("低代码渲染类型")
    private Integer lowCodeRenderType;

    /**
     * 低代码具体业务id
     */
    @ChineseDescription("低代码具体业务id")
    private Long lowCodeBizId;

    /**
     * 低代码具体业务名称
     */
    @ChineseDescription("低代码具体业务名称")
    private String lowCodeBizName;

}
