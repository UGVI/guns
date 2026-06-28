package cn.stylefeng.roses.kernel.wecom.modular.org.factory;

import cn.stylefeng.roses.kernel.rule.enums.YesOrNotEnum;
import cn.stylefeng.roses.kernel.sys.api.enums.org.OrgTypeEnum;
import cn.stylefeng.roses.kernel.sys.modular.org.entity.HrOrganization;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComDepartment;
import cn.stylefeng.roses.kernel.wecom.core.properties.WeComProperties;
import jakarta.annotation.Resource;
import org.springframework.stereotype.Component;

import java.math.BigDecimal;

/**
 * 企业微信组织机构转换器
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Component
public class WeComOrgFactory {

    @Resource
    private WeComProperties weComProperties;

    /**
     * 微信部门 -> HrOrganization（不含 orgParentId / orgPids / orgLevel）
     *
     * @author fengshuonan
     * @since 2026/06/27
     */
    public HrOrganization toHrOrganization(WeComDepartment dept, Long orgId) {
        HrOrganization org = new HrOrganization();
        org.setOrgId(orgId);
        org.setOrgName(dept.getName());
        org.setOrgCode(String.valueOf(dept.getId()));
        // orgSort 不在此处直接取企微 order（企微大在前 vs 系统小在前，方向相反）；
        // 占位为 0，由 WeComOrgTreeHelper.applyWeComSiblingSort 在同步流程中按同级分组统一映射
        org.setOrgSort(BigDecimal.ZERO);
        org.setStatusFlag(1);
        org.setOrgType(dept.getParentid() == null || dept.getParentid() == 0 ? OrgTypeEnum.COMPANY.getCode() : OrgTypeEnum.DEPT.getCode());
        org.setMasterOrgId(String.valueOf(dept.getId()));
        org.setMasterOrgParentId(dept.getParentid() != null ? String.valueOf(dept.getParentid()) : null);
        org.setDelFlag(YesOrNotEnum.N.getCode());
        org.setTenantId(weComProperties.getTenantId());
        return org;
    }

}
