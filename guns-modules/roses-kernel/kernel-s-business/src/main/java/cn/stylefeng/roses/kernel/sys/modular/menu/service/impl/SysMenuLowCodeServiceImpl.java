package cn.stylefeng.roses.kernel.sys.modular.menu.service.impl;

import cn.hutool.core.util.ObjectUtil;
import cn.hutool.extra.spring.SpringUtil;
import cn.stylefeng.roses.kernel.sys.api.callback.MenuBusinessRenderCallback;
import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeBusiness;
import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeTypeInfo;
import cn.stylefeng.roses.kernel.sys.modular.menu.pojo.request.SysMenuGetBusinessRequest;
import cn.stylefeng.roses.kernel.sys.modular.menu.service.SysMenuLowCodeService;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;

/**
 * 菜单低代码业务
 *
 * @author fengshuonan
 * @since 2026/5/19 11:27
 */
@Service
public class SysMenuLowCodeServiceImpl implements SysMenuLowCodeService {

    @Override
    public List<LowCodeTypeInfo> getLowCodeTypeList() {
        Map<String, MenuBusinessRenderCallback> callbackMap = SpringUtil.getBeansOfType(MenuBusinessRenderCallback.class);
        if (ObjectUtil.isEmpty(callbackMap)) {
            return new ArrayList<>();
        }

        // 遍历所有实现类
        Collection<MenuBusinessRenderCallback> callbacks = callbackMap.values();
        List<LowCodeTypeInfo> lowCodeTypeInfoList = new ArrayList<>();
        for (MenuBusinessRenderCallback callback : callbacks) {
            LowCodeTypeInfo lowCodeTypeInfo = new LowCodeTypeInfo();
            lowCodeTypeInfo.setLowCodeRenderType(callback.lowCodeRenderType());
            lowCodeTypeInfo.setLowCodeRenderTypeName(callback.lowCodeRenderTypeName());
            lowCodeTypeInfoList.add(lowCodeTypeInfo);
        }

        return lowCodeTypeInfoList;
    }

    @Override
    public List<LowCodeBusiness> getLowCodeBusinessList(SysMenuGetBusinessRequest sysMenuGetBusinessRequest) {

        Map<String, MenuBusinessRenderCallback> callbackMap = SpringUtil.getBeansOfType(MenuBusinessRenderCallback.class);
        if (ObjectUtil.isEmpty(callbackMap)) {
            return new ArrayList<>();
        }

        // 查找类型一致的bean
        MenuBusinessRenderCallback menuBusinessRenderCallback = callbackMap.values().stream().filter(
                callback -> callback.lowCodeRenderType().equals(sysMenuGetBusinessRequest.getLowCodeRenderType())).findFirst().orElse(null);
        if (menuBusinessRenderCallback == null) {
            return new ArrayList<>();
        }

        return menuBusinessRenderCallback.getBusinessViewList(sysMenuGetBusinessRequest.getAppId(), sysMenuGetBusinessRequest.getSearchText());
    }

}
