package cn.stylefeng.roses.kernel.wecom.modular.org.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 单个部门的同步明细
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Data
public class WeComOrgSyncItemVo {

    /**
     * 企业微信部门 id
     */
    @ChineseDescription("企业微信部门id")
    private Integer weComDeptId;

    /**
     * Guns 组织机构 id
     */
    @ChineseDescription("Guns组织机构id")
    private Long orgId;

    /**
     * 部门名称
     */
    @ChineseDescription("部门名称")
    private String orgName;

    /**
     * 同步动作编码，见 WeComOrgSyncActionEnum
     */
    @ChineseDescription("同步动作编码")
    private Integer action;

    /**
     * 同步动作描述
     */
    @ChineseDescription("同步动作描述")
    private String actionName;

}
