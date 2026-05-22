package cn.stylefeng.roses.kernel.sys.modular.user.pojo.dto;

import lombok.Data;

import java.util.Set;

/**
 * 查询用户列表的DTO，用来传递给sql的参数
 *
 * @author fengshuonan
 * @since 2026/5/22 23:15
 */
@Data
public class UserQueryDTO {

    /**
     * 搜索关键字
     */
    private String searchText;

    /**
     * 状态：1-正常，2-冻结，3-临时冻结
     */
    private Integer statusFlag;

    /**
     * 组织机构id查询条件
     */
    private Long orgIdCondition;

    /**
     * 用户拥有权限范围的机构id集合
     */
    private Set<Long> userOrgIdList;

}
