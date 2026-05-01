package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

/**
 * 校验租户是否连接正常
 *
 * @author fengshuonan
 * @since 2025/5/12 15:33
 */
@Data
public class ValidateUrlRequest {

    /**
     * 数据库类型：直接传递class名称
     */
    @ChineseDescription("数据库类型：直接传递class名称")
    @NotBlank(message = "数据库类型不能为空")
    private String jdbcClass;

    /**
     * JDBC账号
     */
    @ChineseDescription("JDBC账号")
    @NotBlank(message = "JDBC账号不能为空")
    private String jdbcAccount;

    /**
     * JDBC密码
     */
    @ChineseDescription("JDBC密码")
    @NotBlank(message = "JDBC密码不能为空")
    private String jdbcPassword;

    /**
     * JDBC链接URL
     */
    @ChineseDescription("JDBC链接URL")
    @NotBlank(message = "JDBC链接URL不能为空")
    private String jdbcUrl;

}
