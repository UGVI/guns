package cn.stylefeng.roses.ent.saas.modular.auth.mapper;

import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantPackageAuth;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantPackageAuthRequest;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.response.TenantPackageAuthVo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 租户-功能包授权范围 Mapper 接口
 *
 * @author fengshuonan
 * @since 2024/01/21 15:55
 */
public interface TenantPackageAuthMapper extends BaseMapper<TenantPackageAuth> {

    /**
     * 获取自定义查询列表
     *
     * @author fengshuonan
     * @since 2024/01/21 15:55
     */
    List<TenantPackageAuthVo> customFindList(@Param("page") Page page, @Param("param")TenantPackageAuthRequest request);

}
