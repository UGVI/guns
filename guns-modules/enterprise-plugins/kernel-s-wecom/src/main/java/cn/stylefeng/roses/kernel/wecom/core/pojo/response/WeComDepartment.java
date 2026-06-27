package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.List;

/**
 * 企业微信部门信息
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComDepartment {

    /**
     * 部门id
     */
    @ChineseDescription("部门id")
    private Integer id;

    /**
     * 部门名称
     */
    @ChineseDescription("部门名称")
    private String name;

    /**
     * 部门英文名称
     */
    @ChineseDescription("部门英文名称")
    private String nameEn;

    /**
     * 部门负责人的 userid 列表
     */
    @ChineseDescription("部门负责人的userid列表")
    private List<String> departmentLeader;

    /**
     * 父部门id
     */
    @ChineseDescription("父部门id")
    private Integer parentid;

    /**
     * 在父部门中的次序值
     */
    @ChineseDescription("在父部门中的次序值")
    private Long order;

}
