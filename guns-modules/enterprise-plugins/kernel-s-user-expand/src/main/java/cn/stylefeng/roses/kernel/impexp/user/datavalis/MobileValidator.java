package cn.stylefeng.roses.kernel.impexp.user.datavalis;

import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.kernel.impexp.user.datavalis.base.BaseValidator;
import cn.stylefeng.roses.kernel.impexp.user.pojo.base.ExcelLineParseResult;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * 手机号的校验（更新至最新号段）
 *
 * @author fengshuonan
 * @since 2024/2/6 23:07
 */
public class MobileValidator implements BaseValidator {

    @Override
    public ExcelLineParseResult getValidateResult(String originValue) {

        if (ObjectUtil.isEmpty(originValue)) {
            return new ExcelLineParseResult(originValue);
        }

        // 去除所有空白字符
        String cleanedValue = originValue.replaceAll("\\s+", "");

        // 中国最新手机号正则表达式
        // 最新号段包括：
        // 13[0-9], 14[5-9], 15[0-9], 16[5-7], 17[0-9], 18[0-9], 19[0-9]
        String regex = "^1([3-9])\\d{9}$";

        // 更详细的号段校验（可选）
        // String regex = "^1(3[0-9]|4[5-9]|5[0-9]|6[5-7]|7[0-9]|8[0-9]|9[0-9])\\d{8}$";

        Pattern pattern = Pattern.compile(regex);
        Matcher matcher = pattern.matcher(cleanedValue);
        boolean isValid = matcher.matches();

        if (isValid) {
            return new ExcelLineParseResult(cleanedValue);
        } else {
            return new ExcelLineParseResult(false, originValue, cleanedValue, "手机号格式不正确");
        }
    }

}
