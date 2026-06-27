package cn.stylefeng.roses.kernel.wecom.core.pojo.response;

import cn.stylefeng.roses.kernel.rule.annotation.ChineseDescription;
import lombok.Data;

import java.util.List;

/**
 * 企业微信成员详情响应封装
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Data
public class WeComUserDetailResponse {

    /**
     * 返回码，为0表示成功，非0表示调用失败
     */
    @ChineseDescription("返回码")
    private Integer errcode;

    /**
     * 对返回码的文本描述内容
     */
    @ChineseDescription("返回码文本描述")
    private String errmsg;

    /**
     * 成员 UserID，对应管理端的账号，企业内必须唯一
     */
    @ChineseDescription("成员UserID")
    private String userid;

    /**
     * 成员名称
     */
    @ChineseDescription("成员名称")
    private String name;

    /**
     * 成员所属部门 id 列表
     */
    @ChineseDescription("成员所属部门id列表")
    private List<Integer> department;

    /**
     * 部门内的排序值列表，数量必须和 department 一致
     */
    @ChineseDescription("部门内排序值列表")
    private List<Integer> order;

    /**
     * 职务信息
     */
    @ChineseDescription("职务信息")
    private String position;

    /**
     * 手机号码
     */
    @ChineseDescription("手机号码")
    private String mobile;

    /**
     * 性别：0-未定义，1-男性，2-女性
     */
    @ChineseDescription("性别：0-未定义，1-男性，2-女性")
    private String gender;

    /**
     * 邮箱
     */
    @ChineseDescription("邮箱")
    private String email;

    /**
     * 企业邮箱
     */
    @ChineseDescription("企业邮箱")
    private String bizMail;

    /**
     * 在所在部门内是否为部门负责人
     */
    @ChineseDescription("是否为部门负责人列表")
    private List<Integer> isLeaderInDept;

    /**
     * 直属上级 UserID 列表
     */
    @ChineseDescription("直属上级UserID列表")
    private List<String> directLeader;

    /**
     * 头像 url
     */
    @ChineseDescription("头像url")
    private String avatar;

    /**
     * 头像缩略图 url
     */
    @ChineseDescription("头像缩略图url")
    private String thumbAvatar;

    /**
     * 座机
     */
    @ChineseDescription("座机")
    private String telephone;

    /**
     * 别名
     */
    @ChineseDescription("别名")
    private String alias;

    /**
     * 地址
     */
    @ChineseDescription("地址")
    private String address;

    /**
     * 全局唯一 open_userid
     */
    @ChineseDescription("全局唯一open_userid")
    private String openUserid;

    /**
     * 主部门 id
     */
    @ChineseDescription("主部门id")
    private Integer mainDepartment;

    /**
     * 扩展属性
     */
    @ChineseDescription("扩展属性")
    private WeComExtattr extattr;

    /**
     * 激活状态：1-已激活，2-已禁用，4-未激活，5-退出企业
     */
    @ChineseDescription("激活状态：1-已激活，2-已禁用，4-未激活，5-退出企业")
    private Integer status;

    /**
     * 员工个人二维码 url
     */
    @ChineseDescription("员工个人二维码url")
    private String qrCode;

    /**
     * 成员对外属性
     */
    @ChineseDescription("成员对外属性")
    private WeComExternalProfile externalProfile;

    /**
     * 对外职务
     */
    @ChineseDescription("对外职务")
    private String externalPosition;

}
