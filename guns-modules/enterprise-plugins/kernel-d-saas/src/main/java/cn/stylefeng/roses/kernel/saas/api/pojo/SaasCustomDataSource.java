package cn.stylefeng.roses.kernel.saas.api.pojo;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 租户单独的数据源信息封装
 *
 * @author fengshuonan
 * @since 2025/5/7 21:31
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
public class SaasCustomDataSource {

    /**
     * 数据库类型：直接传递class名称
     */
    @ChineseDescription("数据库类型：直接传递class名称")
    private String jdbcClass;

    /**
     * JDBC账号
     */
    @ChineseDescription("JDBC账号")
    private String jdbcAccount;

    /**
     * JDBC密码
     */
    @ChineseDescription("JDBC密码")
    private String jdbcPassword;

    /**
     * JDBC链接URL
     */
    @ChineseDescription("JDBC链接URL")
    private String jdbcUrl;

}
