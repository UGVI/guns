package cn.stylefeng.roses.ent.saas.modular.manager.pojo.request;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

/**
 * 租户删除的请求
 *
 * @author fengshuonan
 * @since 2025/5/5 1:02
 */
@Data
public class TenantDeleteRequest {

    /**
     * 主键id
     */
    @NotNull(message = "租户id不能为空")
    @ChineseDescription("租户id")
    private Long tenantId;

}
