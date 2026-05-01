package cn.stylefeng.roses.ent.saas.modular.manager.service.impl;

import cn.hutool.core.bean.BeanUtil;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.util.ObjectUtil;
import cn.stylefeng.roses.ent.saas.modular.auth.entity.TenantLink;
import cn.stylefeng.roses.ent.saas.modular.auth.pojo.request.TenantLinkRequest;
import cn.stylefeng.roses.ent.saas.modular.auth.service.TenantLinkService;
import cn.stylefeng.roses.ent.saas.modular.auth.service.TenantPackageAuthService;
import cn.stylefeng.roses.ent.saas.modular.manager.entity.Tenant;
import cn.stylefeng.roses.ent.saas.modular.manager.enums.TenantExceptionEnum;
import cn.stylefeng.roses.ent.saas.modular.manager.factory.TenantAuthLinkFactory;
import cn.stylefeng.roses.ent.saas.modular.manager.factory.TenantBaseInfoFactory;
import cn.stylefeng.roses.ent.saas.modular.manager.mapper.TenantMapper;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.request.*;
import cn.stylefeng.roses.ent.saas.modular.manager.pojo.response.TenantDetailResponse;
import cn.stylefeng.roses.ent.saas.modular.manager.service.InitTenantService;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantInitLogService;
import cn.stylefeng.roses.ent.saas.modular.manager.service.TenantService;
import cn.stylefeng.roses.kernel.auth.api.TenantCodeGetApi;
import cn.stylefeng.roses.kernel.db.api.factory.PageFactory;
import cn.stylefeng.roses.kernel.db.api.factory.PageResultFactory;
import cn.stylefeng.roses.kernel.db.api.pojo.druid.DruidProperties;
import cn.stylefeng.roses.kernel.db.api.pojo.entity.BaseEntity;
import cn.stylefeng.roses.kernel.db.api.pojo.page.PageResult;
import cn.stylefeng.roses.kernel.db.mp.tenant.context.TenantSwitchContext;
import cn.stylefeng.roses.kernel.db.mp.tenant.pojo.TenantSwitchInfo;
import cn.stylefeng.roses.kernel.dsctn.api.pojo.request.DatabaseInfoRequest;
import cn.stylefeng.roses.kernel.dsctn.context.DataSourceContext;
import cn.stylefeng.roses.kernel.dsctn.modular.service.DatabaseInfoService;
import cn.stylefeng.roses.kernel.rule.enums.StatusEnum;
import cn.stylefeng.roses.kernel.rule.enums.YesOrNotEnum;
import cn.stylefeng.roses.kernel.rule.exception.base.ServiceException;
import cn.stylefeng.roses.kernel.saas.api.constants.SaasConstants;
import cn.stylefeng.roses.kernel.saas.api.enums.DataModeTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.enums.DataSourceTypeEnum;
import cn.stylefeng.roses.kernel.saas.api.enums.TenantStatusEnum;
import cn.stylefeng.roses.kernel.saas.api.exception.SaasException;
import cn.stylefeng.roses.kernel.saas.api.util.TenantUtil;
import cn.stylefeng.roses.kernel.sys.api.enums.role.RoleTypeEnum;
import cn.stylefeng.roses.kernel.sys.api.expander.TenantConfigExpander;
import cn.stylefeng.roses.kernel.sys.modular.org.service.HrOrganizationService;
import cn.stylefeng.roses.kernel.sys.modular.role.entity.SysRole;
import cn.stylefeng.roses.kernel.sys.modular.role.service.SysRoleService;
import cn.stylefeng.roses.kernel.sys.modular.user.service.SysUserService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import jakarta.annotation.Resource;
import org.springframework.context.annotation.Primary;
import org.springframework.stereotype.Service;
import org.springframework.transaction.PlatformTransactionManager;
import org.springframework.transaction.support.TransactionTemplate;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 租户信息业务实现层
 *
 * @author fengshuonan
 * @date 2023/08/30 17:04
 */
@Service
@Primary
public class TenantServiceImpl extends ServiceImpl<TenantMapper, Tenant> implements TenantService, TenantCodeGetApi {

    @Resource
    private SysUserService sysUserService;

    @Resource
    private HrOrganizationService hrOrganizationService;

    @Resource
    private SysRoleService sysRoleService;

    @Resource
    private TenantLinkService tenantLinkService;

    @Resource
    private TenantPackageAuthService tenantPackageAuthService;

    @Resource
    private InitTenantService initTenantService;

    @Resource
    private TenantInitLogService tenantInitLogService;

    @Resource
    private PlatformTransactionManager transactionManager;

    @Resource
    private DatabaseInfoService databaseInfoService;

    @Override
    public void add(TenantAddRequest tenantAddRequest) {

        // 单独开一个小事务，处理基本信息的保存
        TransactionTemplate transactionTemplate = new TransactionTemplate(transactionManager);
        Tenant tenant = transactionTemplate.execute(status -> {
            try {
                // 1. 校验请求参数
                this.validateTenantAddParams(tenantAddRequest);

                // 2. 初始化并保存租户的基础信息
                Tenant newTenant = initTenantService.createTenantBaseInfo(tenantAddRequest);

                // 3. 初始化并保存租户的功能包信息
                initTenantService.createTenantPackageLink(newTenant.getTenantId(), tenantAddRequest.getTenantLinkList());

                // 4. 保存租户初始化的日志（防止初始化过程中失败）
                tenantInitLogService.createInitLog(newTenant.getTenantId());

                return newTenant;
            } catch (Exception e) {
                status.setRollbackOnly();
                throw e;
            }
        });

        // 5. 初始化租户数据（异步）
        initTenantService.prepareTenantAdminInfo(tenant, tenantAddRequest);
    }

    @Override
    public void del(TenantDeleteRequest tenantDeleteRequest) {

        // 不能删除根租户
        if (TenantConfigExpander.getDefaultRootTenantId().equals(tenantDeleteRequest.getTenantId())) {
            throw new ServiceException(TenantExceptionEnum.CANNOT_DELETE_ROOT_TENANT);
        }

        // 将租户状态改为3-准备删除状态，一个月后即将清空数据
        LambdaUpdateWrapper<Tenant> tenantLambdaUpdateWrapper = new LambdaUpdateWrapper<>();
        tenantLambdaUpdateWrapper.eq(Tenant::getTenantId, tenantDeleteRequest.getTenantId());
        tenantLambdaUpdateWrapper.set(Tenant::getStatusFlag, TenantStatusEnum.ITEM_3.getCode());
        tenantLambdaUpdateWrapper.set(Tenant::getScheduledDeletionTime, DateUtil.offsetMonth(new Date(), 1));
        this.update(tenantLambdaUpdateWrapper);
    }

    @Override
    public void edit(TenantEditRequest tenantEditRequest) {

        // 不能修改根租户
        if (TenantConfigExpander.getDefaultRootTenantId().equals(tenantEditRequest.getTenantId())) {
            throw new ServiceException(TenantExceptionEnum.CANNOT_EDIT_ROOT_TENANT);
        }

        // 非永久租户，到期时间不能为空
        if (YesOrNotEnum.N.getCode().equals(tenantEditRequest.getPermanentFlag())) {
            if (ObjectUtil.isEmpty(tenantEditRequest.getExpireDate())) {
                throw new SaasException(TenantExceptionEnum.TENANT_EXP_TIME_IS_NULL);
            }
        }

        // 更新租户的基本信息
        Tenant tenant = this.queryTenant(tenantEditRequest.getTenantId());
        TenantBaseInfoFactory.updateTenantInfo(tenant, tenantEditRequest);
        this.updateById(tenant);

        // 更新租户的关联的功能包绑定
        List<TenantLink> tenantPackageLink = TenantAuthLinkFactory.createTenantPackageLink(tenant.getTenantId(), tenantEditRequest.getTenantLinkList());
        if (ObjectUtil.isNotEmpty(tenantPackageLink)) {

            // 修改租户的功能包绑定
            this.tenantLinkService.updateTenantAuthPackageLink(tenantEditRequest.getTenantId(), tenantPackageLink);

            // 重新更新租户的权限
            this.tenantPackageAuthService.updateTenantPackageRole(tenantEditRequest.getTenantId(), tenantPackageLink.stream().map(TenantLink::getPackageId).collect(Collectors.toList()));
        }
    }

    @Override
    public TenantDetailResponse detail(TenantRequest tenantRequest) {

        TenantDetailResponse responseResult = new TenantDetailResponse();

        // 1. 查询基本信息
        LambdaQueryWrapper<Tenant> tenantLambdaQueryWrapper = new LambdaQueryWrapper<>();
        tenantLambdaQueryWrapper.eq(Tenant::getTenantId, tenantRequest.getTenantId());
        tenantLambdaQueryWrapper.select(Tenant::getTenantId, Tenant::getTenantName, Tenant::getTenantCode, Tenant::getEmail, Tenant::getSafePhone, Tenant::getActiveDate, Tenant::getExpireDate,
                BaseEntity::getCreateTime, BaseEntity::getUpdateTime, Tenant::getTenantLogo, Tenant::getStatusFlag, Tenant::getCompanyName, Tenant::getCompanyAddress, Tenant::getCompanySocialCode,
                Tenant::getDataMode, Tenant::getPermanentFlag);
        Tenant tenant = this.getOne(tenantLambdaQueryWrapper, false);
        if (tenant == null) {
            return null;
        }
        BeanUtil.copyProperties(tenant, responseResult);

        // 2. 查询统计信息
        TenantSwitchInfo tenantSwitchInfo = new TenantSwitchInfo(tenant.getTenantId(), tenant.getTenantCode(), tenant.getDataMode());
        TenantSwitchContext.me().changeTenant(tenantSwitchInfo, () -> {

            // 携带租户的统计信息
            Long userCount = null;
            try {
                userCount = sysUserService.count();
            } catch (Exception e) {
                log.error("统计用户数量出错!", e);
            }
            responseResult.setTenantUserCount(userCount);

            // 鞋带租户的组织机构统计信息
            long orgCount = 0;
            try {
                orgCount = hrOrganizationService.count();
            } catch (Exception e) {
                log.error("统计机构数量出错!", e);
            }
            responseResult.setTenantOrgCount(orgCount);

            return 0;
        });

        // 3. 设置租户的功能包列表
        TenantLinkRequest tenantLinkRequest = new TenantLinkRequest();
        tenantLinkRequest.setTenantId(tenant.getTenantId());
        List<TenantLink> list = tenantLinkService.findList(tenantLinkRequest);
        responseResult.setTenantLinkList(list);

        // 4. 查询jdbc连接信息，如果是采用的数据库分离的方式
        if (tenant.getDataMode().equals(DataModeTypeEnum.ITEM_2.getCode())) {
            Map<String, DruidProperties> dataSourcesConfs = DataSourceContext.getDataSourcesConfs();
            for (Map.Entry<String, DruidProperties> entry : dataSourcesConfs.entrySet()) {
                if (entry.getKey().equals(TenantUtil.getTenantDatasourceCode(tenant.getTenantCode()))) {
                    DruidProperties druidProperties = entry.getValue();
                    responseResult.setJdbcClass(druidProperties.getDriverClassName());
                    responseResult.setJdbcUrl(druidProperties.getUrl());
                    responseResult.setJdbcAccount(druidProperties.getUsername());
                    responseResult.setJdbcPassword(druidProperties.getPassword());
                }
            }
        }

        return responseResult;
    }

    @Override
    public PageResult<Tenant> findPage(TenantRequest tenantRequest) {
        LambdaQueryWrapper<Tenant> wrapper = createWrapper(tenantRequest);

        // 只查询列表需要的字段
        wrapper.select(Tenant::getTenantId, Tenant::getTenantName, Tenant::getTenantCode, Tenant::getTenantLogo, Tenant::getCompanyName, Tenant::getEmail, Tenant::getSafePhone, Tenant::getStatusFlag,
                Tenant::getActiveDate, Tenant::getExpireDate, BaseEntity::getCreateTime);

        Page<Tenant> tenantPage = this.page(PageFactory.defaultPage(), wrapper);

        // 填充是否正在初始化的标识
        List<Tenant> tenantList = tenantPage.getRecords();
        if (ObjectUtil.isNotEmpty(tenantList)) {
            tenantInitLogService.fillInitLogList(tenantList);
        }

        return PageResultFactory.createPageResult(tenantPage);
    }

    @Override
    public boolean checkTenantCodeAlreadyExisted(TenantRequest tenantRequest) {
        LambdaQueryWrapper<Tenant> tenantLambdaQueryWrapper = new LambdaQueryWrapper<>();
        tenantLambdaQueryWrapper.eq(Tenant::getTenantCode, tenantRequest.getTenantCode());

        if (ObjectUtil.isNotEmpty(tenantRequest.getTenantId())) {
            tenantLambdaQueryWrapper.ne(Tenant::getTenantId, tenantRequest.getTenantId());
        }

        return this.count(tenantLambdaQueryWrapper) > 0;
    }

    @Override
    public Set<Long> getTenantAdminRoleId(Long tenantId) {

        LambdaQueryWrapper<SysRole> sysRoleLambdaQueryWrapper = new LambdaQueryWrapper<>();
        sysRoleLambdaQueryWrapper.eq(SysRole::getRoleType, RoleTypeEnum.SYSTEM_ROLE.getCode());
        sysRoleLambdaQueryWrapper.eq(SysRole::getStatusFlag, StatusEnum.ENABLE.getCode());
        sysRoleLambdaQueryWrapper.eq(SysRole::getRoleCode, SaasConstants.TENANT_ADMIN_ROLE_CODE);
        sysRoleLambdaQueryWrapper.eq(SysRole::getTenantId, tenantId);

        // 切换到对应租户查询
        return TenantSwitchContext.me().changeTenant(tenantId, () -> {

            List<SysRole> list = null;
            try {
                list = sysRoleService.list(sysRoleLambdaQueryWrapper);
            } catch (Exception e) {
                log.error("查询租户管理员角色出错!", e);
                return new HashSet<>();
            }

            if (ObjectUtil.isEmpty(list)) {
                return new HashSet<>();
            } else {
                return list.stream().map(SysRole::getRoleId).collect(Collectors.toSet());
            }

        });
    }

    @Override
    public void updateTenantActive(Long tenantId) {
        LambdaUpdateWrapper<Tenant> tenantLambdaUpdateWrapper = new LambdaUpdateWrapper<>();
        tenantLambdaUpdateWrapper.eq(Tenant::getTenantId, tenantId);
        tenantLambdaUpdateWrapper.set(Tenant::getActiveFlag, YesOrNotEnum.Y.getCode());
        this.update(tenantLambdaUpdateWrapper);
    }

    @Override
    public void updateStatus(TenantUpdateStatusRequest tenantUpdateStatusRequest) {
        // 1. 获取原始租户的信息
        Tenant tenant = this.queryTenant(tenantUpdateStatusRequest.getTenantId());

        // 2. 如果是从取消删除状态修改为启用状态，则需要清空激活时间
        if (tenantUpdateStatusRequest.getStatusFlag().equals(StatusEnum.ENABLE.getCode())) {
            tenant.setScheduledDeletionTime(null);
        }

        // 3. 更新租户状态
        tenant.setStatusFlag(tenantUpdateStatusRequest.getStatusFlag());

        this.updateById(tenant);
    }

    @Override
    public Boolean validateUrlStatus(ValidateUrlRequest validateUrlRequest) {
        DatabaseInfoRequest param = new DatabaseInfoRequest();
        param.setJdbcDriver(validateUrlRequest.getJdbcClass());
        param.setJdbcUrl(validateUrlRequest.getJdbcUrl());
        param.setUsername(validateUrlRequest.getJdbcAccount());
        param.setPassword(validateUrlRequest.getJdbcPassword());
        try {
            databaseInfoService.validateConnection(param);
            return true;
        } catch (Exception e) {
            return false;
        }
    }

    @Override
    public List<Tenant> findList(TenantRequest tenantRequest) {
        LambdaQueryWrapper<Tenant> wrapper = this.createWrapper(tenantRequest);

        // 只查询编码和名称
        wrapper.select(Tenant::getTenantId, Tenant::getTenantCode, Tenant::getTenantName);

        return this.list(wrapper);
    }

    @Override
    public Long getTenantIdByCode(String tenantCode) {

        // 如果租户编码为空，那么返回默认的租户id
        if (ObjectUtil.isEmpty(tenantCode)) {
            return TenantConfigExpander.getDefaultRootTenantId();
        }

        // 查询租户id，这里只查询启用并且激活的租户，禁用租户的返回租户不存在
        LambdaQueryWrapper<Tenant> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(Tenant::getTenantCode, tenantCode);
        queryWrapper.eq(Tenant::getStatusFlag, StatusEnum.ENABLE.getCode());
        queryWrapper.eq(Tenant::getActiveFlag, YesOrNotEnum.Y.getCode());
        queryWrapper.select(Tenant::getTenantId);
        Tenant tenant = this.getOne(queryWrapper);

        if (tenant != null) {
            return tenant.getTenantId();
        }

        throw new ServiceException(TenantExceptionEnum.TENANT_EXISTED);
    }

    @Override
    public TenantSwitchInfo getTenantSwitchInfo(Long tenantId) {
        TenantSwitchInfo tenantSwitchInfo = new TenantSwitchInfo();

        LambdaQueryWrapper<Tenant> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(Tenant::getTenantId, tenantId);
        wrapper.select(Tenant::getTenantCode, Tenant::getDataMode, Tenant::getTenantId);
        Tenant tenant = this.getOne(wrapper, false);
        if (tenant == null) {
            return null;
        }

        tenantSwitchInfo.setTenantId(tenant.getTenantId());
        tenantSwitchInfo.setTenantCode(tenant.getTenantCode());
        tenantSwitchInfo.setDataMode(tenant.getDataMode());

        return tenantSwitchInfo;
    }

    @Override
    public TenantSwitchInfo getTenantSwitchInfo(String tenantCode) {
        TenantSwitchInfo tenantSwitchInfo = new TenantSwitchInfo();

        LambdaQueryWrapper<Tenant> wrapper = new LambdaQueryWrapper<>();
        wrapper.select(Tenant::getTenantCode, Tenant::getDataMode, Tenant::getTenantId);
        wrapper.eq(Tenant::getTenantCode, tenantCode);
        Tenant tenant = this.getOne(wrapper, false);
        if (tenant == null) {
            return null;
        }

        tenantSwitchInfo.setTenantCode(tenant.getTenantCode());
        tenantSwitchInfo.setDataMode(tenant.getDataMode());
        tenantSwitchInfo.setTenantId(tenant.getTenantId());

        return tenantSwitchInfo;
    }

    /**
     * 获取信息
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    private Tenant queryTenant(Long tenantId) {
        Tenant tenant = this.getById(tenantId);
        if (ObjectUtil.isEmpty(tenant)) {
            throw new ServiceException(TenantExceptionEnum.TENANT_NOT_EXISTED);
        }
        return tenant;
    }

    /**
     * 创建查询wrapper
     *
     * @author fengshuonan
     * @date 2023/08/30 17:04
     */
    private LambdaQueryWrapper<Tenant> createWrapper(TenantRequest tenantRequest) {
        LambdaQueryWrapper<Tenant> queryWrapper = new LambdaQueryWrapper<>();

        // 如果没传递激活状态，默认查询激活的
        if (ObjectUtil.isNotEmpty(tenantRequest.getActiveFlag())) {
            queryWrapper.eq(Tenant::getActiveFlag, tenantRequest.getActiveFlag());
        }

        // 根据租户编码，租户名称，公司名称模糊查询
        String searchText = tenantRequest.getSearchText();
        if (ObjectUtil.isNotEmpty(searchText)) {
            queryWrapper.nested(i -> {
                i.like(Tenant::getTenantCode, searchText).or().like(Tenant::getTenantName, searchText).or().like(Tenant::getCompanyName, searchText);
            });
        }

        return queryWrapper;
    }

    /**
     * 校验租户新增的参数
     *
     * @author fengshuonan
     * @since 2025/5/4 22:55
     */
    private void validateTenantAddParams(TenantAddRequest tenantAddRequest) {
        // 如果是数据源类型是数据库分离，需要校验数据源选择是否为空
        if (DataModeTypeEnum.ITEM_2.getCode().equals(tenantAddRequest.getDataMode())) {

            Integer dataSourceType = tenantAddRequest.getDataSourceType();
            if (ObjectUtil.isEmpty(dataSourceType)) {
                throw new ServiceException(TenantExceptionEnum.TENANT_DATASOURCE_TYPE_NOT_NULL);
            }

            // 如果选择了其他数据源，则数据库连接类型不能为空
            if (DataSourceTypeEnum.ITEM_2.getCode().equals(dataSourceType)) {

                if (ObjectUtil.isEmpty(tenantAddRequest.getJdbcClass())) {
                    throw new SaasException(TenantExceptionEnum.DATASOURCE_CONFIG_IS_NULL, "数据库类型，JDBC Class");
                }

                if (ObjectUtil.isEmpty(tenantAddRequest.getJdbcAccount())) {
                    throw new SaasException(TenantExceptionEnum.DATASOURCE_CONFIG_IS_NULL, "JDBC账号");
                }

                if (ObjectUtil.isEmpty(tenantAddRequest.getJdbcPassword())) {
                    throw new SaasException(TenantExceptionEnum.DATASOURCE_CONFIG_IS_NULL, "JDBC密码");
                }

                if (ObjectUtil.isEmpty(tenantAddRequest.getJdbcUrl())) {
                    throw new SaasException(TenantExceptionEnum.DATASOURCE_CONFIG_IS_NULL, "JDBC链接URL");
                }
            }

            // 非永久租户，到期时间不能为空
            if (YesOrNotEnum.N.getCode().equals(tenantAddRequest.getPermanentFlag())) {
                if (ObjectUtil.isEmpty(tenantAddRequest.getExpireDate())) {
                    throw new SaasException(TenantExceptionEnum.TENANT_EXP_TIME_IS_NULL);
                }
            }
        }
    }

}