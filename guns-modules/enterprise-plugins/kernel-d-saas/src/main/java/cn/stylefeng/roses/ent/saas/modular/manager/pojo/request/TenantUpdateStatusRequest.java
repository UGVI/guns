package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 更新租户状态的请求
 *
 * @author fengshuonan
 * @since 2025/5/5 14:47
 */
@Data
public class TenantUpdateStatusRequest {

    /**
     * 租户id
     */
    @ChineseDescription("租户id")
    @NotNull(message = "租户id不能为空")
    private Long tenantId;

    /**
     * 租户状态：1-启用，2-禁用，3-准备删除
     */
    @NotNull(message = "租户状态不能为空")
    @ChineseDescription("租户状态：1-启用，2-禁用，3-准备删除")
    private Integer statusFlag;

}
