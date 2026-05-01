package cn.stylefeng.roses.ent.saas.modular.reg.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import cn.stylefeng.roses.kernel.rule.pojo.request.BaseRequest;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;
import lombok.EqualsAndHashCode;

/**
 * 租户注册，发送邮箱验证码的请求
 *
 * @author fengshuonan
 * @since 2024-02-22 18:45
 */
@EqualsAndHashCode(callSuper = true)
@Data
public class TenantRegSendEmailRequest extends BaseRequest {

    /**
     * 注册邮箱
     */
    @NotBlank(message = "注册邮箱不能为空")
    @ChineseDescription("注册邮箱")
    private String email;

    /**
     * 拖拽验证码的key
     */
    @ChineseDescription("拖拽验证码的key")
    @NotBlank(message = "拖拽验证码的key不能为空")
    private String verKey;

    /**
     * 拖拽验证码的值
     */
    @ChineseDescription("拖拽验证码的值")
    @NotBlank(message = "拖拽验证码的值不能为空")
    private String verCode;

}
