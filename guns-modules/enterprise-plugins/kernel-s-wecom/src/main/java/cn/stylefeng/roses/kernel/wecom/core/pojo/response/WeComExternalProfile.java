package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.List;

/**
 * 企业微信成员对外属性
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComExternalProfile {

    /**
     * 企业简称
     */
    @ChineseDescription("企业简称")
    private String externalCorpName;

    /**
     * 视频号信息
     */
    @ChineseDescription("视频号信息")
    private WeComWechatChannels wechatChannels;

    /**
     * 对外属性列表，结构与 extattr.attrs 一致，额外支持小程序类型
     */
    @ChineseDescription("对外属性列表")
    private List<WeComExtattrItem> externalAttr;

}
