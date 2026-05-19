package cn.stylefeng.roses.kernel.sys.api.pojo.menu;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 低代码渲染类型的详细信息
 *
 * @author fengshuonan
 * @since 2026/5/19 11:11
 */
@Data
public class LowCodeTypeInfo {

    /**
     * 低代码渲染类型
     */
    @ChineseDescription("低代码渲染类型")
    private Integer lowCodeRenderType;

    /**
     * 低代码渲染类型名称
     */
    @ChineseDescription("低代码渲染类型名称")
    private String lowCodeRenderTypeName;

}
