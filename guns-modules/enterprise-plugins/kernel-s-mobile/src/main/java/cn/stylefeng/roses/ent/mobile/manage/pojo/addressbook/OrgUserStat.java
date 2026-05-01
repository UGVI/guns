package cn.stylefeng.roses.ent.mobile.manage.pojo.addressbook;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 机构下人员统计信息
 *
 * @author fengshuonan
 * @since 2024-03-29 12:57
 */
@Data
public class OrgUserStat {

    /**
     * 机构id
     */
    @ChineseDescription("机构id")
    private Long orgId;

    /**
     * 机构下有用户数量
     */
    @ChineseDescription("机构下有用户数量")
    private Integer userCount = 0;

}
