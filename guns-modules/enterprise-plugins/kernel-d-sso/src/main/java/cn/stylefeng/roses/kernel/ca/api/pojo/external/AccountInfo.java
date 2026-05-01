package cn.stylefeng.roses.kernel.ca.api.pojo.external;

import lombok.Data;

/**
 * 账号相关信息
 *
 * @author fengshuonan
 * @date 2021/2/24 10:08
 */
@Data
public class AccountInfo {

    /**
     * 用户id
     */
    private Long userId;

    /**
     * 账号
     */
    private String account;

    /**
     * 账号的姓名显示
     */
    private String realName;

}
