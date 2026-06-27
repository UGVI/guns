package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 企业微信部门-用户关系
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComDeptUser {

    /**
     * 成员 userid
     */
    @ChineseDescription("成员userid")
    private String userid;

    /**
     * 部门id
     */
    @ChineseDescription("部门id")
    private Integer department;

}
