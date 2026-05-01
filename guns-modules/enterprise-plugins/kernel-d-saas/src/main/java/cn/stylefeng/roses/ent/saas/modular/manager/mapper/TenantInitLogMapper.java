package cn.stylefeng.roses.ent.saas.modular.manager.mapper;

import cn.stylefeng.roses.ent.saas.modular.manager.entity.TenantInitLog;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.TenantInitLogRequest;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.response.TenantInitLogVo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 租户初始化日志 Mapper 接口
 *
 * @author fengshuonan
 * @since 2025/05/04 11:18
 */
public interface TenantInitLogMapper extends BaseMapper<TenantInitLog> {

    /**
     * 获取自定义查询列表
     *
     * @author fengshuonan
     * @since 2025/05/04 11:18
     */
    List<TenantInitLogVo> customFindList(@Param("page") Page page, @Param("param")TenantInitLogRequest request);

}
