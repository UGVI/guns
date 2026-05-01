package cn.stylefeng.roses.ent.saas.modular.auth.mapper;

import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantPackage;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantPackageRequest;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.response.TenantPackageVo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 租户-功能包 Mapper 接口
 *
 * @author fengshuonan
 * @since 2024/01/21 15:55
 */
public interface TenantPackageMapper extends BaseMapper<TenantPackage> {

    /**
     * 获取自定义查询列表
     *
     * @author fengshuonan
     * @since 2024/01/21 15:55
     */
    List<TenantPackageVo> customFindList(@Param("page") Page page, @Param("param")TenantPackageRequest request);

}
