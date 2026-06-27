package cn.stylefeng.roses.kernel.wecom.modular.auth.service.impl;

import cn.hutool.core.collection.CollectionUtil;
import cn.stylefeng.roses.kernel.auth.api.AuthServiceApi;
import cn.stylefeng.roses.kernel.auth.api.pojo.auth.LoginResponse;
import cn.stylefeng.roses.kernel.db.mp.tenant.holder.TenantSwitchHolder;
import cn.stylefeng.roses.kernel.sys.modular.user.entity.SysUser;
import cn.stylefeng.roses.kernel.sys.modular.user.mapper.SysUserMapper;
import cn.stylefeng.roses.kernel.wecom.core.client.WeComApiClient;
import cn.stylefeng.roses.kernel.wecom.core.exception.WeComException;
import cn.stylefeng.roses.kernel.wecom.core.exception.enums.WeComExceptionEnum;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComAccessTokenResponse;
import cn.stylefeng.roses.kernel.wecom.core.pojo.response.WeComUserDetailResponse;
import cn.stylefeng.roses.kernel.wecom.modular.auth.service.WeComAuthService;
import cn.stylefeng.roses.kernel.wecom.modular.auth.service.WeComTokenService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import jakarta.annotation.Resource;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * 企业微信扫码登录服务实现
 *
 * @author fengshuonan
 * @since 2026/06/27
 */
@Slf4j
@Service
public class WeComAuthServiceImpl implements WeComAuthService {

    @Resource
    private WeComTokenService weComTokenService;

    @Resource
    private WeComApiClient weComApiClient;

    @Resource
    private AuthServiceApi authServiceApi;

    @Resource
    private SysUserMapper sysUserMapper;

    /**
     * 企业微信扫码登录
     *
     * @param code 前端扫码成功后获取的授权码
     * @author fengshuonan
     * @since 2026/06/27
     */
    @Override
    public LoginResponse auth(String code) {

        try {
            TenantSwitchHolder.set(false);

            // 1. 获取 access_token，并调用企微接口换取 userid
            WeComAccessTokenResponse accessTokenResponse = weComTokenService.getAccessToken();
            WeComUserDetailResponse userInfoResponse = weComApiClient.getUserInfoByCode(accessTokenResponse.getAccess_token(), code);
            if (userInfoResponse.getErrcode() != null && userInfoResponse.getErrcode() != 0) {
                log.error("获取企业微信用户信息失败，errcode={}，errmsg={}", userInfoResponse.getErrcode(), userInfoResponse.getErrmsg());
                throw new WeComException(WeComExceptionEnum.GET_USER_INFO_FAILED);
            }

            // 2. 根据 master_user_id 查询本地已同步用户
            String userid = userInfoResponse.getUserid();
            LambdaQueryWrapper<SysUser> queryWrapper = new LambdaQueryWrapper<>();
            queryWrapper.eq(SysUser::getMasterUserId, userid);
            List<SysUser> sysUserList = sysUserMapper.selectList(queryWrapper);

            // 3. 调用系统登录接口签发 token
            if (CollectionUtil.isNotEmpty(sysUserList)) {
                SysUser sysUser = sysUserList.get(0);
                return authServiceApi.loginWithUserName(sysUser.getAccount());
            } else {
                log.warn("企业微信登录失败，未找到本地用户，userid={}", userid);
                throw new WeComException(WeComExceptionEnum.LOGIN_FAILED);
            }
        } finally {
            TenantSwitchHolder.remove();
        }

    }

}
