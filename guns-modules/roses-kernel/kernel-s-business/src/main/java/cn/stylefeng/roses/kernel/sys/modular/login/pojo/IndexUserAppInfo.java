package cn.stylefeng.roses.kernel.sys.modular.login.pojo;

import cn.stylefeng.roses.kernel.file.api.format.FileUrlFormatProcess;
import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.annotation.SimpleFieldFormat;
import lombok.Data;

import java.util.List;


/**
 * 用户的应用详情信息，用在首页获取用户信息
 *
 * @author fengshuonan
 * @since 2023/6/19 22:18
 */
@Data
public class IndexUserAppInfo {

    /**
     * 应用id
     */
    @ChineseDescription("应用id")
    private Long appId;

    /**
     * 应用名称
     */
    @ChineseDescription("应用名称")
    private String appName;

    /**
     * 应用图标的文件id
     */
    @ChineseDescription("应用图标的文件id")
    @SimpleFieldFormat(processClass = FileUrlFormatProcess.class)
    private Long appIcon;

    /**
     * 图标类型：1-文件id，2-选择emoji，3-选择iconify
     */
    @ChineseDescription("图标类型：1-文件id，2-选择emoji，3-选择iconify")
    private Integer iconType;

    /**
     * 项目图标，通过文件上传
     */
    @ChineseDescription("项目图标，通过文件上传")
    private Long iconFileId;

    /**
     * 项目图标的编码
     */
    @ChineseDescription("项目图标的编码")
    private String iconCode;

    /**
     * 项目图标的背景色
     */
    @ChineseDescription("项目图标的背景色")
    private String iconBackground;

    /**
     * 应用描述
     */
    @ChineseDescription("应用描述")
    private String remark;

    /**
     * 应用菜单集合
     */
    @ChineseDescription("应用菜单集合")
    private List<IndexUserMenuInfo> menuList;

    /**
     * 是否是当前登录用户激活的（选中的）
     */
    @ChineseDescription("是否是当前登录用户激活的（选中的）")
    private Boolean currentSelectFlag;

}
