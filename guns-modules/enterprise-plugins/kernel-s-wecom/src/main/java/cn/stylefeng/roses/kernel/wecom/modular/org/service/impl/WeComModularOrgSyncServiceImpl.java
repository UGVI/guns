package cn.stylefeng.roses.kernel.wecom.modular.org.service.impl;

import cn.hutool.core.collection.ListUtil;
import cn.hutool.core.util.StrUtil;
import cn.stylefeng.roses.kernel.db.mp.tenant.holder.TenantSwitchHolder;
import cn.stylefeng.roses.kernel.rule.enums.StatusEnum;
import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.sys.modular.org.mapper.HrOrganizationMapper;
import cn.stylefeng.roses.kernel.wecom.core.client.WeComApiClient;
import cn.stylefeng.roses.kernel.wecom.core.exception.WeComException;
import cn.stylefeng.roses.kernel.wecom.core.exception.enums.WeComExceptionEnum;
import cn.stylefeng.roses.kernel.wecom.core.helper.WeComOrgTreeHelper;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComAccessTokenResponse;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComDepartment;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComDepartmentListResponse;
import cn.stylefeng.roses.kernel.wecom.core.properties.WeComProperties;
import cn.stylefeng.roses.kernel.wecom.modular.auth.service.WeComTokenService;
import cn.stylefeng.roses.kernel.wecom.modular.org.enums.WeComOrgSyncActionEnum;
import cn.stylefeng.roses.kernel.wecom.modular.org.enums.WeComOrgSyncEventTypeEnum;
import cn.stylefeng.roses.kernel.wecom.modular.org.factory.WeComOrgFactory;
import cn.stylefeng.roses.kernel.wecom.modular.org.helper.WeComOrgSyncProgressHelper;
import cn.stylefeng.roses.kernel.wecom.modular.org.pojo.WeComOrgSyncItemVo;
import cn.stylefeng.roses.kernel.wecom.modular.org.pojo.WeComOrgSyncResult;
import cn.stylefeng.roses.kernel.wecom.modular.org.service.WeComModularOrgSyncService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.toolkit.IdWorker;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.web.servlet.mvc.method.annotation.SseEmitter;

import java.math.BigDecimal;
import java.util.*;
import java.util.concurrent.locks.ReentrantLock;
import java.util.stream.Collectors;

/**
 * 企业微信部门同步服务实现（幂等 + SSE 进度推送）
 * <p>
 * 同步策略：
 * 1. 调用企微「获取部门列表」接口拉取全量部门（含名称，比 simplelist 更适合入库）
 * 2. 以 master_org_id = 企微部门 id 作为幂等键，已存在则更新并保留 org_id
 * 3. 重建 orgParentId / orgPids / orgLevel 后批量写入
 * 4. 企微侧已删除的部门在本库软删除（del_flag = Y）
 *
 * @author fengshuonan
 * @since 2026/06/28 10:00
 */
@Slf4j
@Service
public class WeComModularOrgSyncServiceImpl implements WeComModularOrgSyncService {

    private static final String DEL_FLAG_NO = "N";

    private static final String DEL_FLAG_YES = "Y";

    /**
     * 防止并发重复同步导致数据竞争
     */
    private final ReentrantLock syncLock = new ReentrantLock();

    @Resource
    private WeComTokenService weComTokenService;

    @Resource
    private WeComApiClient weComApiClient;

    @Resource
    private WeComOrgFactory weComOrgConverter;

    @Resource
    private WeComOrgTreeHelper weComOrgTreeHelper;

    @Resource
    private WeComProperties weComProperties;

    @Resource
    private HrOrganizationMapper hrOrganizationMapper;

    @Override
    public WeComOrgSyncResult syncDepartmentsWithSse(SseEmitter emitter) {
        if (!syncLock.tryLock()) {
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.ERROR, "已有同步任务进行中，请稍后再试");
            throw new WeComException(WeComExceptionEnum.SYNC_IN_PROGRESS);
        }
        try {
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.START, "开始同步企业微信部门");
            return doSyncDepartments(emitter);
        } catch (WeComException ex) {
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.ERROR, ex.getUserTip());
            throw ex;
        } catch (Exception ex) {
            log.error("企业微信部门同步异常", ex);
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.ERROR, "同步失败：" + ex.getMessage());
            throw ex;
        } finally {
            syncLock.unlock();
        }
    }

    /**
     * 执行同步主流程
     *
     * @param emitter SSE 连接
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    protected WeComOrgSyncResult doSyncDepartments(SseEmitter emitter) {
        try {
            TenantSwitchHolder.set(false);

            // 1. 获取 access_token
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.FETCH_TOKEN, "正在获取企业微信 access_token");
            WeComAccessTokenResponse accessTokenResponse = weComTokenService.getAccessToken();

            // 2. 拉取企微部门全量列表（含部门名称，用于入库）
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.FETCH_DEPARTMENTS, "正在拉取企业微信部门列表");
            WeComDepartmentListResponse deptResponse = weComApiClient.listDepartments(accessTokenResponse.getAccess_token());
            if (deptResponse.getErrcode() != null && deptResponse.getErrcode() != 0) {
                throw new WeComException(WeComExceptionEnum.GET_DEPARTMENT_LIST_FAILED);
            }

            // 拉倒数据为空，直接返回空
            List<WeComDepartment> weComReturnDeptList = deptResponse.getDepartment();
            if (weComReturnDeptList == null || weComReturnDeptList.isEmpty()) {
                WeComOrgSyncResult emptyResult = buildResult(0, 0, 0, 0, 0, 0);
                WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.COMPLETE, "部门列表为空，无需同步", null, null, emptyResult);
                return emptyResult;
            }
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.FETCH_DEPARTMENTS, "拉取完成，共 " + weComReturnDeptList.size() + " 个部门", null, weComReturnDeptList.size(), null);

            // 3. 加载本地已同步的组织（含软删记录，便于恢复）
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.LOAD_LOCAL, "正在加载本地已同步的组织机构");
            Map<String, HrOrganization> existingByMasterId = this.loadExistingOrganizations();
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.LOAD_LOCAL, "本地已有 " + existingByMasterId.size() + " 条企微来源组织");

            // 4. 建立企微部门 id -> Guns orgId 映射（已存在则复用 orgId，保证幂等）
            Map<Integer, Long> wechatDeptIdToOrgIdMap = buildWechatDeptIdToOrgIdMap(weComReturnDeptList, existingByMasterId);

            // 5. 构建全部组织实体 key是Guns的orgId，value是Guns的HrOrganization
            Map<Long, HrOrganization> orgMap = new HashMap<>();
            for (WeComDepartment weComDepartment : weComReturnDeptList) {
                Long orgId = wechatDeptIdToOrgIdMap.get(weComDepartment.getId());
                HrOrganization org = weComOrgConverter.toHrOrganization(weComDepartment, orgId);
                resolveOrgParentId(org, weComDepartment, wechatDeptIdToOrgIdMap);
                orgMap.put(orgId, org);
            }

            // 5.1 排序方向转换：企微 order「大在前」-> 本系统 orgSort「小在前」
            //     必须在 resolveOrgParentId 之后调用（需要正确的 orgParentId 才能按同级分组），
            //     且在 applyTreeMetadata 之前调用（BFS 构建树时会按 orgSort 升序遍历子节点）
            weComOrgTreeHelper.applyWeComSiblingSort(orgMap, weComReturnDeptList, wechatDeptIdToOrgIdMap);

            // 6. BFS 排序并计算 orgPids / orgLevel
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.BUILD_TREE, "正在构建组织树层级关系");
            applyTreeMetadata(orgMap);

            // 7. 对比本地数据，区分新增/更新/无变化，并推送逐条进度
            int createdCount = 0;
            int updatedCount = 0;
            int unchangedCount = 0;
            int restoredCount = 0;
            List<HrOrganization> toInsert = new ArrayList<>();
            List<HrOrganization> toUpdate = new ArrayList<>();
            int total = weComReturnDeptList.size();

            for (WeComDepartment deptItem : weComReturnDeptList) {
                String masterOrgId = String.valueOf(deptItem.getId());
                Long orgId = wechatDeptIdToOrgIdMap.get(deptItem.getId());
                HrOrganization org = orgMap.get(orgId);
                HrOrganization existing = existingByMasterId.get(masterOrgId);

                if (existing == null) {
                    toInsert.add(org);
                    createdCount++;
                } else {
                    boolean wasDeleted = DEL_FLAG_YES.equals(existing.getDelFlag());
                    boolean contentChanged = isContentChanged(existing, org);
                    if (wasDeleted) {
                        org.setDelFlag(DEL_FLAG_NO);
                        org.setStatusFlag(StatusEnum.ENABLE.getCode());
                        toUpdate.add(org);
                        restoredCount++;
                        if (contentChanged) {
                            updatedCount++;
                        } else {
                            unchangedCount++;
                        }
                    } else if (contentChanged) {
                        toUpdate.add(org);
                        updatedCount++;
                    } else {
                        unchangedCount++;
                    }
                }
            }

            // 8. 写入数据库，每次只写500条
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.PERSIST, "正在写入数据库，新增 " + toInsert.size() + " 条，更新 " + toUpdate.size() + " 条");
            if (!toInsert.isEmpty()) {
                List<List<HrOrganization>> split = ListUtil.split(toInsert, 500);
                for (List<HrOrganization> hrOrganizations : split) {
                    hrOrganizationMapper.insertBatchSomeColumn(hrOrganizations);
                    WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.PERSIST, "分批写入数据，写入成功 " + hrOrganizations.size() + " 条");
                }
            }
            for (HrOrganization org : toUpdate) {
                hrOrganizationMapper.updateById(org);
            }

            // 9. 软删除企微侧已不存在的部门
            Set<String> currentMasterIds = weComReturnDeptList.stream()
                    .map(dept -> String.valueOf(dept.getId()))
                    .collect(Collectors.toSet());
            int removedCount = softRemoveObsoleteOrganizations(existingByMasterId, currentMasterIds, emitter);

            WeComOrgSyncResult result = buildResult(total, createdCount, updatedCount, unchangedCount, restoredCount, removedCount);

            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.COMPLETE, "同步完成", total, total, result);
            log.info("企业微信部门同步完成，total={}，created={}，updated={}，unchanged={}，restored={}，removed={}", total, createdCount, updatedCount, unchangedCount, restoredCount, removedCount);
            return result;
        } finally {
            TenantSwitchHolder.remove();
        }
    }

    /**
     * 加载当前租户下所有企微来源的组织
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private Map<String, HrOrganization> loadExistingOrganizations() {
        LambdaQueryWrapper<HrOrganization> wrapper = new LambdaQueryWrapper<>();
        wrapper.eq(HrOrganization::getTenantId, weComProperties.getTenantId()).isNotNull(HrOrganization::getMasterOrgId);
        List<HrOrganization> existingList = hrOrganizationMapper.selectList(wrapper);
        Map<String, HrOrganization> result = new HashMap<>();
        for (HrOrganization org : existingList) {
            if (StrUtil.isNotBlank(org.getMasterOrgId())) {
                result.put(org.getMasterOrgId(), org);
            }
        }
        return result;
    }

    /**
     * 建立企微部门 id 到 Guns orgId 的映射
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private Map<Integer, Long> buildWechatDeptIdToOrgIdMap(List<WeComDepartment> deptList, Map<String, HrOrganization> existingByMasterId) {
        Map<Integer, Long> map = new HashMap<>();
        for (WeComDepartment dept : deptList) {
            String masterOrgId = String.valueOf(dept.getId());
            HrOrganization existing = existingByMasterId.get(masterOrgId);
            if (existing != null) {
                map.put(dept.getId(), existing.getOrgId());
            } else {
                map.put(dept.getId(), IdWorker.getId());
            }
        }
        return map;
    }

    /**
     * 解析并设置 orgParentId
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private void resolveOrgParentId(HrOrganization org, WeComDepartment dept, Map<Integer, Long> wechatDeptIdToOrgIdMap) {
        Integer parentWeComId = dept.getParentid();
        if (parentWeComId == null || parentWeComId == 0) {
            org.setOrgParentId(-1L);
            return;
        }
        Long parentOrgId = wechatDeptIdToOrgIdMap.get(parentWeComId);
        if (parentOrgId != null) {
            org.setOrgParentId(parentOrgId);
        } else {
            log.warn("未找到企微父部门 id={} 对应的 orgId，部门[{}]作为根节点处理", parentWeComId, dept.getName());
            org.setOrgParentId(-1L);
        }
    }

    /**
     * BFS 排序后写入 orgPids 与 orgLevel
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private void applyTreeMetadata(Map<Long, HrOrganization> orgMap) {
        List<HrOrganization> sortedOrgs = weComOrgTreeHelper.sortByLevel(orgMap);
        Map<Long, Long> parentMapping = new HashMap<>();
        for (HrOrganization org : sortedOrgs) {
            parentMapping.put(org.getOrgId(), org.getOrgParentId());
        }
        for (HrOrganization org : sortedOrgs) {
            String orgPids = weComOrgTreeHelper.buildOrgPids(org.getOrgId(), parentMapping);
            org.setOrgPids(orgPids);
            org.setOrgLevel(weComOrgTreeHelper.calculateOrgLevel(orgPids));
        }
    }

    /**
     * 判断业务字段是否有变化（不含 orgPids/orgLevel，后续统一重算）
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private boolean isContentChanged(HrOrganization existing, HrOrganization latest) {
        return !Objects.equals(existing.getOrgName(), latest.getOrgName())
                || !Objects.equals(existing.getOrgShortName(), latest.getOrgShortName())
                || !Objects.equals(existing.getOrgCode(), latest.getOrgCode())
                || !bigDecimalEquals(existing.getOrgSort(), latest.getOrgSort())
                || !Objects.equals(existing.getOrgType(), latest.getOrgType())
                || !Objects.equals(existing.getMasterOrgParentId(), latest.getMasterOrgParentId())
                || !Objects.equals(existing.getOrgParentId(), latest.getOrgParentId())
                || !Objects.equals(existing.getOrgPids(), latest.getOrgPids())
                || !Objects.equals(existing.getOrgLevel(), latest.getOrgLevel());
    }

    /**
     * 软删除企微侧已移除的部门
     *
     * @author fengshuonan
     * @since 2026/06/28 10:00
     */
    private int softRemoveObsoleteOrganizations(Map<String, HrOrganization> existingByMasterId,
                                                Set<String> currentMasterIds,
                                                SseEmitter emitter) {
        int removedCount = 0;
        for (HrOrganization existing : existingByMasterId.values()) {
            if (currentMasterIds.contains(existing.getMasterOrgId())) {
                continue;
            }
            if (DEL_FLAG_YES.equals(existing.getDelFlag())) {
                continue;
            }
            existing.setDelFlag(DEL_FLAG_YES);
            hrOrganizationMapper.updateById(existing);
            removedCount++;

            WeComOrgSyncItemVo itemVo = new WeComOrgSyncItemVo();
            itemVo.setWeComDeptId(Integer.valueOf(existing.getMasterOrgId()));
            itemVo.setOrgId(existing.getOrgId());
            itemVo.setOrgName(existing.getOrgName());
            itemVo.setAction(WeComOrgSyncActionEnum.REMOVE.getCode());
            itemVo.setActionName(WeComOrgSyncActionEnum.REMOVE.getMessage());
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.CLEAN_REMOVED, "软删除失效部门：" + existing.getOrgName(), null, null, itemVo);
        }
        if (removedCount > 0) {
            WeComOrgSyncProgressHelper.send(emitter, WeComOrgSyncEventTypeEnum.CLEAN_REMOVED, "共软删除 " + removedCount + " 个失效部门");
        }
        return removedCount;
    }

    private WeComOrgSyncItemVo buildItemVo(WeComDepartment dept, Long orgId, String orgName, WeComOrgSyncActionEnum action) {
        WeComOrgSyncItemVo itemVo = new WeComOrgSyncItemVo();
        itemVo.setWeComDeptId(dept.getId());
        itemVo.setOrgId(orgId);
        itemVo.setOrgName(orgName);
        itemVo.setAction(action.getCode());
        itemVo.setActionName(action.getMessage());
        return itemVo;
    }

    private WeComOrgSyncResult buildResult(int total, int created, int updated, int unchanged, int restored, int removed) {
        WeComOrgSyncResult result = new WeComOrgSyncResult();
        result.setTotalCount(total);
        result.setCreatedCount(created);
        result.setUpdatedCount(updated);
        result.setUnchangedCount(unchanged);
        result.setRestoredCount(restored);
        result.setRemovedCount(removed);
        return result;
    }

    /**
     * 针对BigDecimal进行数值比较，以免1.00 不等于 1
     *
     * @param a 左侧值
     * @param b 右侧值
     * @return 两者均为 null 或数值相等时返回 true
     * @author fengshuonan
     * @since 2026/6/28 10:50
     */
    private boolean bigDecimalEquals(BigDecimal a, BigDecimal b) {
        if (a == null && b == null) {
            return true;
        }
        if (a == null || b == null) {
            return false;
        }
        return a.compareTo(b) == 0;
    }

}
