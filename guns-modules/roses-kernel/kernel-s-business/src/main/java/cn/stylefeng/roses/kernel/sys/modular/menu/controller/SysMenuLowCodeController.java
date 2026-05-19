package cn.stylefeng.roses.kernel.sys.modular.menu.controller;

import cn.stylefeng.roses.kernel.rule.pojo.response.ResponseData;
import cn.stylefeng.roses.kernel.rule.pojo.response.SuccessResponseData;
import cn.stylefeng.roses.kernel.scanner.api.annotation.ApiResource;
import cn.stylefeng.roses.kernel.scanner.api.annotation.GetResource;
import cn.stylefeng.roses.kernel.sys.api.constants.PermissionCodeConstants;
import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeBusiness;
import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeTypeInfo;
import cn.stylefeng.roses.kernel.sys.modular.menu.pojo.request.SysMenuGetBusinessRequest;
import cn.stylefeng.roses.kernel.sys.modular.menu.service.SysMenuLowCodeService;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * 涉及低代码拓展的菜单配置接口
 *
 * @author fengshuonan
 * @since 2026/5/19 11:10
 */
@RestController
@ApiResource(name = "涉及低代码拓展的菜单配置接口", requiredPermission = true, requirePermissionCode = PermissionCodeConstants.AUTH_MENU)
@Slf4j
public class SysMenuLowCodeController {

    @Resource
    private SysMenuLowCodeService sysMenuLowCodeService;

    /**
     * 获取低代码类型下拉列表
     *
     * @author fengshuonan
     * @since 2026/5/19 11:10
     */
    @GetResource(name = "获取低代码类型下拉列表", path = "/sysMenu/lowCode/getTypeList")
    public ResponseData<List<LowCodeTypeInfo>> getTypeList() {
        List<LowCodeTypeInfo> lowCodeTypeList = sysMenuLowCodeService.getLowCodeTypeList();
        return new SuccessResponseData<>(lowCodeTypeList);
    }

    /**
     * 获取制定类型下业务列表
     *
     * @author fengshuonan
     * @since 2026/5/19 11:53
     */
    @GetResource(name = "获取制定类型下业务列表", path = "/sysMenu/lowCode/getLowCodeBusinessList")
    public ResponseData<List<LowCodeBusiness>> getLowCodeBusinessList(@Validated SysMenuGetBusinessRequest sysMenuGetBusinessRequest) {
        List<LowCodeBusiness> lowCodeTypeList = sysMenuLowCodeService.getLowCodeBusinessList(sysMenuGetBusinessRequest.getLowCodeRenderType(), sysMenuGetBusinessRequest.getSearchText());
        return new SuccessResponseData<>(lowCodeTypeList);
    }

}
