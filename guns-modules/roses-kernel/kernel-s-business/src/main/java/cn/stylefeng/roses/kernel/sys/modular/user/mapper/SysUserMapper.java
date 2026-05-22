package cn.stylefeng.roses.kernel.sys.modular.user.mapper;

import cn.stylefeng.roses.kernel.db.mp.injector.CustomBaseMapper;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUser;
import cn.stylefeng.roses.kernel.sys.modular.user.pojo.dto.UserQueryDTO;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import org.apache.ibatis.annotations.Param;

import java.util.List;

/**
 * 系统用户 Mapper 接口
 *
 * @author fengshuonan
 * @date 2023/06/10 21:26
 */
public interface SysUserMapper extends CustomBaseMapper<SysUser> {

    /**
     * 查询用户的分页列表
     * <p>
     * 带有数据权限，查询条件等参数的筛选
     *
     * @author fengshuonan
     * @since 2026/5/22 23:20
     */
    List<SysUser> queryUserPageList(@Param("page") Page page, @Param("param") UserQueryDTO userQueryDTO);

}