package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

/**
 * 企业微信视频号信息
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComWechatChannels {

    /**
     * 视频号名称
     */
    @ChineseDescription("视频号名称")
    private String nickname;

    /**
     * 视频号状态
     */
    @ChineseDescription("视频号状态")
    private Integer status;

}
