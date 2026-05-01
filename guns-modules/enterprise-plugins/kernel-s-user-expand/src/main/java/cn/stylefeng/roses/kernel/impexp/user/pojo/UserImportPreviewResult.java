package cn.stylefeng.roses.kernel.impexp.user.pojo;

import lombok.Data;

import java.util.List;

/**
 * 导入用户 预览结果的响应
 *
 * @author fengshuonan
 * @since 2024-02-18 17:38
 */
@Data
public class UserImportPreviewResult {

    /**
     * 是否全部成功
     */
    private Boolean totalSuccess = true;

    /**
     * 预览的数据
     */
    private List<UserExcelImportPreview> previewData;

}
