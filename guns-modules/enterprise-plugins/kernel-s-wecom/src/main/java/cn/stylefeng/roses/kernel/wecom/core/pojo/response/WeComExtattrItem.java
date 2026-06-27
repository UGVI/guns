package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.Map;

/**
 * 企业微信成员扩展属性项
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComExtattrItem {

    /**
     * 属性类型：0-文本，1-网页，2-小程序
     */
    @ChineseDescription("属性类型：0-文本，1-网页，2-小程序")
    private Integer type;

    /**
     * 属性名称
     */
    @ChineseDescription("属性名称")
    private String name;

    /**
     * 文本属性内容，结构为：{value: "文本值"}
     */
    @ChineseDescription("文本属性内容")
    private Map<String, String> text;

    /**
     * 网页属性内容，结构为：{url: "网页地址", title: "网页标题"}
     */
    @ChineseDescription("网页属性内容")
    private Map<String, String> web;

    /**
     * 小程序属性内容，结构为：{appid: "小程序appid", pagepath: "页面路径", title: "小程序标题"}
     */
    @ChineseDescription("小程序属性内容")
    private Map<String, String> miniprogram;

}
