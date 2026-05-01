package cn.stylefeng.roses.ent.saas.modular.manager.controller;

import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.dto.TenantDropdownDTO;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.*;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.response.TenantDetailResponse;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantService;
import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.rule.code.CodeGenerateUtil;
import cn.stylefeng.roses.kernel.rule.code.CodeStrategy;
import cn.stylefeng.roses.kernel.rule.pojo.response.ResponseData;
import cn.stylefeng.roses.kernel.rule.pojo.response.SuccessResponseData;
import cn.stylefeng.roses.kernel.saas.api.constants.SaasConstants;
import cn.stylefeng.roses.kernel.saas.api.expander.SaasConfigExpander;
import cn.stylefeng.roses.kernel.scanner.api.annotation.ApiResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.GetResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.PostResource;
import jakarta.annotation.Resource;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 租户信息控制器
 *
 * @author fengshuonan
 * @date 2023/08/30 17:04
 */
@RestController
@ApiResource(name = "租户信息")
public class TenantController {

    @Resource
    private TenantService tenantService;

    /**
     * 获取租户列表（带分页）
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    @GetResource(name = "获取租户列表（带分页）", path = "/tenant/page", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<PageResult<Tenant>> page(TenantRequest tenantRequest) {
        return new SuccessResponseData<>(tenantService.findPage(tenantRequest));
    }

    /**
     * 添加租户
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    @PostResource(name = "添加租户", path = "/tenant/add", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<Tenant> add(@RequestBody @Validated TenantAddRequest tenantAddRequest) {
        tenantService.add(tenantAddRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 删除租户，非立即删除，会有一个计划时间去删除
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    @PostResource(name = "删除租户", path = "/tenant/delete", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<?> delete(@RequestBody @Validated TenantDeleteRequest tenantDeleteRequest) {
        tenantService.del(tenantDeleteRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 编辑租户
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    @PostResource(name = "编辑租户", path = "/tenant/edit", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<?> edit(@RequestBody @Validated TenantEditRequest tenantEditRequest) {
        tenantService.edit(tenantEditRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 查看详情
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    @GetResource(name = "查看详情", path = "/tenant/detail", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<TenantDetailResponse> detail(@Validated(TenantRequest.detail.class) TenantRequest tenantRequest) {
        return new SuccessResponseData<>(tenantService.detail(tenantRequest));
    }

    /**
     * 检查租户编码是否存在
     *
     * @author fengshuonan
     * @since 2023/8/31 0:25
     */
    @GetResource(name = "检查租户编码是否存在", path = "/tenant/checkTenantCode", requiredLogin = false)
    public ResponseData<Boolean> checkTenantCode(@Validated(TenantRequest.checkTenantCode.class) TenantRequest tenantRequest) {
        boolean flag = tenantService.checkTenantCodeAlreadyExisted(tenantRequest);
        return new SuccessResponseData<>(flag);
    }

    /**
     * 获取租户下拉列表（用来选择租户）
     *
     * @author fengshuonan
     * @since 2023/8/31 0:32
     */
    @GetResource(name = "获取租户下拉列表", path = "/tenant/tenantDropdown", requiredLogin = false)
    public ResponseData<TenantDropdownDTO> tenantDropdown() {

        TenantDropdownDTO tenantDropdownDTO = new TenantDropdownDTO();

        // 获取租户下拉还是手动输入的配置
        Boolean tenantCodeSelectFlag = SaasConfigExpander.getTenantCodeSelectFlag();
        if (tenantCodeSelectFlag) {
            tenantDropdownDTO.setSelectFlag(true);
            List<Tenant> dropDownList = tenantService.findList(new TenantRequest());
            tenantDropdownDTO.setTenantList(dropDownList);
        } else {
            tenantDropdownDTO.setSelectFlag(false);
        }

        return new SuccessResponseData<>(tenantDropdownDTO);
    }

    /**
     * 生成一个租户编码
     *
     * @author fengshuonan
     * @since 2025/5/4 22:32
     */
    @GetResource(name = "生成一个租户编码", path = "/tenant/generateTenantCode", requiredLogin = false)
    public ResponseData<String> generateTenantCode() {
        return new SuccessResponseData<>(CodeGenerateUtil.generateQrCode(CodeStrategy.MIXED, 30));
    }

    /**
     * 更新租户的状态
     *
     * @author fengshuonan
     * @since 2025/5/5 14:47
     */
    @PostResource(name = "更新租户的状态", path = "/tenant/updateStatus", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<?> updateStatus(@RequestBody @Validated TenantUpdateStatusRequest tenantUpdateStatusRequest) {
        tenantService.updateStatus(tenantUpdateStatusRequest);
        return new SuccessResponseData<>();
    }

    /**
     * 校验数据库连接是否可以正常连接
     *
     * @author fengshuonan
     * @since 2025/5/5 14:47
     */
    @PostResource(name = "校验数据库连接是否可以正常连接", path = "/tenant/validateUrlStatus", requiredPermission = true, requirePermissionCode = SaasConstants.TENANT_MENU_CODE)
    public ResponseData<?> validateUrlStatus(@RequestBody @Validated ValidateUrlRequest validateUrlRequest) {
        Boolean isSuccess = tenantService.validateUrlStatus(validateUrlRequest);
        return new SuccessResponseData<>(isSuccess);
    }

}
