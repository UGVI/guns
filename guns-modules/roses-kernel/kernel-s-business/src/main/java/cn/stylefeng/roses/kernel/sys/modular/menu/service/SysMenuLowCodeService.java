package cn.stylefeng.roses.kernel.sys.modular.menu.service;

import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeBusiness;
import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeTypeInfo;
import cn.stylefeng.roses.kernel.sys.modular.menu.pojo.request.SysMenuGetBusinessRequest;

import java.util.List;

/**
 * 低代码菜单服务
 *
 * @author fengshuonan
 * @since 2026/5/19 11:25
 */
public interface SysMenuLowCodeService {

    /**
     * 获取低代码渲染类型列表
     *
     * @author fengshuonan
     * @since 2026/5/19 11:26
     */
    List<LowCodeTypeInfo> getLowCodeTypeList();

    /**
     * 获取制定类型下，低代码业务列表
     * <p>
     * 可以通过searchText关键字查询
     *
     * @author fengshuonan
     * @since 2026/5/19 11:26
     */
    List<LowCodeBusiness> getLowCodeBusinessList(SysMenuGetBusinessRequest sysMenuGetBusinessRequest);

}
