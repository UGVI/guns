package cn.stylefeng.roses.kernel.impexp.org.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 导出机构的请求参数
 *
 * @author fengshuonan
 * @since 2024/2/16 17:54
 */
@Data
public class OrgExportRequest {

    /**
     * 导出指定机构的id
     */
    @ChineseDescription("导出指定机构的id")
    private Long orgId;

    /**
     * 是否包含子集机构
     */
    @ChineseDescription("是否包含子集机构")
    private Boolean containSubOrg;

}
