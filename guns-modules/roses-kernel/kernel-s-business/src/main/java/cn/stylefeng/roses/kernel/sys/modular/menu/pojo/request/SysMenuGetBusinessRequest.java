package cn.stylefeng.roses.kernel.sys.modular.menu.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 获取业务渲染列表的请求
 *
 * @author fengshuonan
 * @since 2026/5/19 11:52
 */
@Data
public class SysMenuGetBusinessRequest {

    /**
     * 低代码渲染类型
     */
    @ChineseDescription("低代码渲染类型")
    @NotNull(message = "请选择低代码渲染类型")
    private Integer lowCodeRenderType;

    /**
     * 应用id
     */
    @ChineseDescription("应用id")
    private Long appId;

    /**
     * 搜索关键字
     */
    @ChineseDescription("搜索关键字")
    private String searchText;

}
