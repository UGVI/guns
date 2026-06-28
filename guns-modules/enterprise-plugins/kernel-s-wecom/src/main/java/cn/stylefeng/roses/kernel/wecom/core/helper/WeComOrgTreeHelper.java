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
     * 将企微部门 order 映射为本系统 orgSort。
     * <p>
     * 企微规则：同级 order 越大越靠前；本系统：orgSort 越小越靠前。
     * 按同级分组，按企微展示顺序依次赋 1、2、3…，仅影响本次同步的企微来源组织。
     *
     * @author fengshuonan
     * @since 2026/06/28
     */
    public void applyWeComSiblingSort(Map<Long, HrOrganization> orgMap, List<WeComDepartment> deptList, Map<Integer, Long> wechatDeptIdToOrgIdMap) {
        Map<Long, Long> weComOrderByOrgId = new HashMap<>();
        for (WeComDepartment dept : deptList) {
            Long orgId = wechatDeptIdToOrgIdMap.get(dept.getId());
            if (orgId != null) {
                long order = dept.getOrder() != null ? Math.abs(dept.getOrder()) : 0L;
                weComOrderByOrgId.put(orgId, order);
            }
        }

        Map<Long, List<HrOrganization>> siblingsByParent = orgMap.values().stream()
                .collect(Collectors.groupingBy(HrOrganization::getOrgParentId));

        for (List<HrOrganization> siblings : siblingsByParent.values()) {
            siblings.sort(Comparator
                    .comparing((HrOrganization org) -> weComOrderByOrgId.getOrDefault(org.getOrgId(),  0L))
                    .reversed()
                    .thenComparing(org -> parseWeComDeptId(org.getMasterOrgId())));

            BigDecimal sort = BigDecimal.ONE;
            for (HrOrganization org : siblings) {
                org.setOrgSort(sort);
                sort = sort.add(BigDecimal.ONE);
            }
        }
    }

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
