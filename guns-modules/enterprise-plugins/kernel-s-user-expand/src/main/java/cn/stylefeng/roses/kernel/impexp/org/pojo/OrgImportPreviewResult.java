package cn.stylefeng.roses.kernel.impexp.org.pojo;

import lombok.Data;

import java.util.List;

/**
 * 导入机构，预览数据的响应
 *
 * @author fengshuonan
 * @since 2024-02-18 18:08
 */
@Data
public class OrgImportPreviewResult {

    /**
     * 是否全部成功
     */
    private Boolean totalSuccess = true;

    /**
     * 预览的数据
     */
    private List<OrgExcelImportPreview> previewData;

}
