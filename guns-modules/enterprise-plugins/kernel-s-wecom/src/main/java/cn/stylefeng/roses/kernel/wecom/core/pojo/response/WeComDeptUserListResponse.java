package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.List;

/**
 * 企业微信部门成员列表响应封装
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComDeptUserListResponse {

    /**
     * 出错返回码，为0表示成功，非0表示调用失败
     */
    @ChineseDescription("出错返回码")
    private Integer errcode;

    /**
     * 返回码提示语
     */
    @ChineseDescription("返回码提示语")
    private String errmsg;

    /**
     * 成员列表
     */
    @ChineseDescription("成员列表")
    private List<WeComUserDetailResponse> userlist;

}
