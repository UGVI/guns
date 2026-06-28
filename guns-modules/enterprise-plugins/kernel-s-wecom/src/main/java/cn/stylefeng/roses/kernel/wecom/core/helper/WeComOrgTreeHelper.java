package cn.stylefeng.roses.kernel.wecom.core.helper;

import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.sys.modular.org.mapper.HrOrganizationMapper;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComDepartment;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 企业微信组织机构树辅助工具
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@Component
public class WeComOrgTreeHelper {

    @Resource
    private HrOrganizationMapper hrOrganizationMapper;

    /**
     * 按层级 BFS 排序组织机构，确保父节点在前
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    public List<HrOrganization> sortByLevel(Map<Long, HrOrganization> orgMap) {
        List<HrOrganization> result = new ArrayList<>();
        List<HrOrganization> roots = orgMap.values().stream()
                .filter(org -> org.getOrgParentId() != null && org.getOrgParentId() == -1L)
                .collect(Collectors.toList());
        Map<Long, List<HrOrganization>> childrenMap = new HashMap<>();
        for (HrOrganization org : orgMap.values()) {
            if (org.getOrgParentId() != null && org.getOrgParentId() != -1L) {
                childrenMap.computeIfAbsent(org.getOrgParentId(), k -> new ArrayList<>()).add(org);
            }
        }
        Queue<HrOrganization> queue = new LinkedList<>(roots);
        while (!queue.isEmpty()) {
            HrOrganization current = queue.poll();
            result.add(current);
            List<HrOrganization> children = childrenMap.get(current.getOrgId());
            if (children != null) {
                children.sort(Comparator.comparing(HrOrganization::getOrgSort, Comparator.nullsLast(Comparator.naturalOrder())));
                queue.addAll(children);
            }
        }
        return result;
    }

    /**
     * 将企微部门 order 映射为本系统 orgSort（排序方向转换）。
     * <p>
     * <b>背景：</b>企微与本系统的同级排序规则相反：
     * <ul>
     *   <li>企微：{@code order} 值越大，在同级部门中越靠前</li>
     *   <li>本系统：{@code orgSort} 值越小，在同级组织中越靠前</li>
     * </ul>
     * 若直接把企微 order 写入 orgSort，同级展示顺序会与企微界面相反。
     * <p>
     * <b>策略：</b>仅在企微同步流程中，按「同一父节点下的兄弟节点」分组处理：
     * <ol>
     *   <li>组内按企微 order 降序排列（复现企微展示顺序）</li>
     *   <li>依次赋 orgSort = 1、2、3…（适配本系统升序规则）</li>
     * </ol>
     * 例如同级三部门企微 order 为 100、50、10，映射后 orgSort 为 1、2、3，展示顺序与企微一致。
     * <p>
     * <b>影响范围：</b>只修改传入 {@code orgMap} 中的企微来源组织，不改动系统手工维护的数据，
     * 也不改变系统全局「orgSort 越小越靠前」的排序逻辑。
     *
     * @param orgMap                 本次同步构建的组织 Map（key=orgId）
     * @param deptList               企微返回的部门全量列表（含 order 字段）
     * @param wechatDeptIdToOrgIdMap 企微部门 id -> 本系统 orgId 映射
     * @author fengshuonan
     * @since 2026/06/28
     */
    public void applyWeComSiblingSort(Map<Long, HrOrganization> orgMap,
                                      List<WeComDepartment> deptList,
                                      Map<Integer, Long> wechatDeptIdToOrgIdMap) {
        // 1. 建立 orgId -> 企微 order 索引，供后续同级排序使用
        Map<Long, Long> weComOrderByOrgId = new HashMap<>();
        for (WeComDepartment dept : deptList) {
            Long orgId = wechatDeptIdToOrgIdMap.get(dept.getId());
            if (orgId != null) {
                // 企微 order 可能为负数，取绝对值与官方文档语义保持一致
                long order = dept.getOrder() != null ? Math.abs(dept.getOrder()) : 0L;
                weComOrderByOrgId.put(orgId, order);
            }
        }

        // 2. 按 orgParentId 分组，每一组即同一父节点下的兄弟部门
        Map<Long, List<HrOrganization>> siblingsByParent = orgMap.values().stream()
                .collect(Collectors.groupingBy(HrOrganization::getOrgParentId));

        for (List<HrOrganization> siblings : siblingsByParent.values()) {
            // 3. 组内排序：order 降序（企微大在前）+ 部门 id 升序（order 相同时的企微默认规则）
            siblings.sort(Comparator
                    .comparing((HrOrganization org) -> weComOrderByOrgId.getOrDefault(org.getOrgId(), 0L))
                    .reversed()
                    .thenComparing(org -> parseWeComDeptId(org.getMasterOrgId())));

            // 4. 按企微展示顺序依次赋 orgSort=1,2,3…，使本系统「小在前」与企微「大在前」对齐
            BigDecimal sort = BigDecimal.ONE;
            for (HrOrganization org : siblings) {
                org.setOrgSort(sort);
                sort = sort.add(BigDecimal.ONE);
            }
        }
    }

    /**
     * 解析 masterOrgId（企微部门 id）为整数，用于 order 相同时的次级排序。
     * <p>
     * 企微官方规则：order 相等时按部门 id 排序。此处取 id 升序作为 tie-breaker，
     * 保证多次同步结果稳定、可预期。
     *
     * @param masterOrgId 本系统存储的企微部门 id（字符串）
     * @return 解析成功返回部门 id；空值或非法格式返回 {@link Integer#MAX_VALUE} 排到末尾
     * @author fengshuonan
     * @since 2026/06/28
     */
    private int parseWeComDeptId(String masterOrgId) {
        if (masterOrgId == null || masterOrgId.isEmpty()) {
            return Integer.MAX_VALUE;
        }
        try {
            return Integer.parseInt(masterOrgId);
        } catch (NumberFormatException ex) {
            return Integer.MAX_VALUE;
        }
    }

    /**
     * 构建 orgPids 路径，格式：[-1],[父id1],[父id2],
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    public String buildOrgPids(Long currentOrgId, Map<Long, Long> parentMapping) {
        List<Long> pathList = new ArrayList<>();
        Set<Long> visited = new HashSet<>();
        Long parentId = parentMapping.get(currentOrgId);

        while (parentId != null && parentId != -1L && !visited.contains(parentId)) {
            visited.add(parentId);
            pathList.add(0, parentId);
            parentId = parentMapping.get(parentId);
        }

        StringBuilder pathBuilder = new StringBuilder();
        pathBuilder.append("[-1],");
        for (Long id : pathList) {
            pathBuilder.append("[").append(id).append("],");
        }
        return pathBuilder.toString();
    }

    /**
     * 根据 orgPids 计算组织层级
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    public int calculateOrgLevel(String orgPids) {
        if (orgPids == null || orgPids.isEmpty()) {
            return 1;
        }
        int count = 0;
        for (int i = 0; i < orgPids.length(); i++) {
            if (orgPids.charAt(i) == '[') {
                count++;
            }
        }
        return count;
    }

    /**
     * 获取所有叶子节点的 orgId（无子部门的节点）
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    public List<Long> getLeafOrgIds() {
        List<HrOrganization> allOrgs = hrOrganizationMapper.selectList(
                new QueryWrapper<HrOrganization>()
                        .isNotNull("master_org_id")
                        .eq("del_flag", "N")
        );

        if (allOrgs.isEmpty()) {
            log.warn("未找到任何已同步的企业微信部门");
            return new ArrayList<>();
        }

        Set<Long> parentOrgIds = allOrgs.stream()
                .map(HrOrganization::getOrgParentId)
                .filter(id -> id != null && id != -1)
                .collect(Collectors.toSet());

        List<Long> leafOrgIds = allOrgs.stream()
                .filter(org -> !parentOrgIds.contains(org.getOrgId()))
                .map(HrOrganization::getOrgId)
                .collect(Collectors.toList());

        log.info("组织机构统计：总数={}，父节点数={}，叶子节点数={}", allOrgs.size(), parentOrgIds.size(), leafOrgIds.size());
        return leafOrgIds;
    }

}
