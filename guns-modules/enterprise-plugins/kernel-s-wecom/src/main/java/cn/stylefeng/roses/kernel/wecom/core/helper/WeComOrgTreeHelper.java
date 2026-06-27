package cn.stylefeng.roses.kernel.wecom.core.helper;

import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.sys.modular.org.mapper.HrOrganizationMapper;
import com.baomidou.mybatisplus.core.conditions.query.QueryWrapper;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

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
