package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.List;

/**
 * 企业微信成员扩展属性
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComExtattr {

    /**
     * 扩展属性列表
     */
    @ChineseDescription("扩展属性列表")
    private List<WeComExtattrItem> attrs;

}
