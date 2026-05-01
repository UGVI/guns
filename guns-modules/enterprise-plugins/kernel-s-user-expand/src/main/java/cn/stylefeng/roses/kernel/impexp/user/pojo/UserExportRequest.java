package cn.stylefeng.roses.kernel.impexp.user.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 用户导出的请求参数
 *
 * @author fengshuonan
 * @since 2024/2/13 21:38
 */
@Data
public class UserExportRequest {

    /**
     * 导出制定机构的id
     */
    @ChineseDescription("导出制定机构的id")
    private Long orgId;

    /**
     * 是否包含子集机构
     */
    @ChineseDescription("是否包含子集机构")
    private Boolean containSubOrg;

}
