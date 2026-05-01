package cn.stylefeng.roses.ent.mobile.manage.service;

import cn.stylefeng.roses.ent.mobile.manage.pojo.addressbook.*;

import java.util.List;

/**
 * 通讯录接口
 *
 * @author fengshuonan
 * @since 2024/3/21 22:11
 */
public interface AddressBookService {

    /**
     * 获取通讯录信息列表
     *
     * @author fengshuonan
     * @since 2024/3/21 22:26
     */
    List<AddressBookItem> getAddressBookItemList(AddressBookRequest addressBookRequest);

    /**
     * 获取通讯录，用户详情
     *
     * @author fengshuonan
     * @since 2024/3/24 22:16
     */
    AddressBookUserDetail getUserInfo(AddressBookUserRequest addressBookUserRequest);

    /**
     * 获取邀请成员的二维码的图片
     *
     * @author fengshuonan
     * @since 2024-04-08 16:28
     */
    void getInviteQrCodePicture(QrCodeCreateRequest qrCodeCreateRequest);

    /**
     * 获取邀请成员的url
     *
     * @author fengshuonan
     * @since 2024-04-08 17:00
     */
    String getInviteUrl(QrCodeCreateRequest qrCodeCreateRequest);

}
