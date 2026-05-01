package cn.stylefeng.roses.ent.saas.modular.manager.service;

import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.*;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.response.TenantDetailResponse;
import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.db.mp.tenant.SaasServiceApi;
import com.baomidou.mybatisplus.extension.service.IService;

import java.util.List;
import java.util.Set;

/**
 * 租户信息 服务类
 *
 * @author fengshuonan
 * @date 2023/08/30 17:04
 */
public interface TenantService extends IService<Tenant>, SaasServiceApi {

    /**
     * 新增租户
     *
     * @param tenantAddRequest 请求参数
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    void add(TenantAddRequest tenantAddRequest);

    /**
     * 删除租户，非立即删除，会有一个计划时间去删除
     *
     * @param tenantDeleteRequest 请求参数
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    void del(TenantDeleteRequest tenantDeleteRequest);

    /**
     * 编辑租户
     *
     * @param tenantEditRequest 请求参数
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    void edit(TenantEditRequest tenantEditRequest);

    /**
     * 查询详情
     *
     * @param tenantRequest 请求参数
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    TenantDetailResponse detail(TenantRequest tenantRequest);

    /**
     * 获取列表
     *
     * @param tenantRequest 请求参数
     * @return List<Tenant>   返回结果
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    List<Tenant> findList(TenantRequest tenantRequest);

    /**
     * 获取列表（带分页）
     *
     * @param tenantRequest 请求参数
     * @return PageResult<Tenant>   返回结果
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    PageResult<Tenant> findPage(TenantRequest tenantRequest);

    /**
     * 校验租户编码是否存在，true-存在，false-不存在
     *
     * @author fengshuonan
     * @since 2023/8/31 0:30
     */
    boolean checkTenantCodeAlreadyExisted(TenantRequest tenantRequest);

    /**
     * 获取租户的管理员角色
     * <p>
     * 也就是为系统类型的租户角色
     *
     * @author fengshuonan
     * @since 2024-01-23 12:57
     */
    Set<Long> getTenantAdminRoleId(Long tenantId);

    /**
     * 更新租户的激活状态
     *
     * @author fengshuonan
     * @since 2025/5/4 20:26
     */
    void updateTenantActive(Long tenantId);

    /**
     * 更新租户的状态
     *
     * @author fengshuonan
     * @since 2025/5/5 14:48
     */
    void updateStatus(TenantUpdateStatusRequest tenantUpdateStatusRequest);

    /**
     * 校验租户是否连接正常
     * <p>
     * true可以用，false-不可用
     *
     * @author fengshuonan
     * @since 2025/5/12 15:33
     */
    Boolean validateUrlStatus(ValidateUrlRequest validateUrlRequest);

}