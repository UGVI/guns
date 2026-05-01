package cn.stylefeng.roses.kernel.impexp.user.datavalis.base;

import cn.stylefeng.roses.kernel.impexp.user.pojo.base.ExcelLineParseResult;

/**
 * 基础的数据校验器
 *
 * @author fengshuonan
 * @since 2024/2/6 21:36
 */
public interface BaseValidator {

    /**
     * 获取对值的校验结果
     *
     * @author fengshuonan
     * @since 2024/2/6 21:38
     */
    ExcelLineParseResult getValidateResult(String originValue);

}
