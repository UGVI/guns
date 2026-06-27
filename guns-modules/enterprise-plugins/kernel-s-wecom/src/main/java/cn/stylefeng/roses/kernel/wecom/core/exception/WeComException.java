package cn.stylefeng.roses.kernel.wecom.core.exception;

import cn.hutool.core.util.StrUtil;
import cn.stylefeng.roses.kernel.rule.exception.AbstractExceptionEnum;
import cn.stylefeng.roses.kernel.rule.exception.base.ServiceException;

/**
 * 企业微信模块业务异常
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
public class WeComException extends ServiceException {

    private static final String MODULE_NAME = "kernel-s-WeCom";

    public WeComException(AbstractExceptionEnum exception, Object... params) {
        super(MODULE_NAME, exception.getErrorCode(), StrUtil.format(exception.getUserTip(), params));
    }

    public WeComException(AbstractExceptionEnum exception) {
        super(MODULE_NAME, exception);
    }

}
