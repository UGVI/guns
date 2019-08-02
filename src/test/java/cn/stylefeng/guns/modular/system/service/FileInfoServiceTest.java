package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.ServiceException;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.core.shiro.ShiroKit;
import cn.stylefeng.guns.modular.system.entity.User;
import cn.stylefeng.guns.modular.system.mapper.FileInfoMapper;
import org.apache.shiro.authc.UsernamePasswordToken;
import org.apache.shiro.subject.Subject;
import org.junit.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.BDDMockito.given;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class FileInfoServiceTest extends BaseJunit {

    @MockBean
    private UserService userService;

    @MockBean
    private FileInfoMapper fileInfoMapper;

    @Autowired
    private FileInfoService fileInfoService;

    @Test(expected = ServiceException.class)
    public void uploadAvatarNoLogin(){

        fileInfoService.uploadAvatar("");
    }

    @Test
    public void uploadAvatar(){
        // 登录
        Subject currentUser = ShiroKit.getSubject();
        currentUser.login(new UsernamePasswordToken(username, password.toCharArray(),true));

        given(userService.getById(anyLong())).willReturn(new User());
        given(fileInfoMapper.insert(any())).willReturn(1);
        given(userService.updateById(any())).willReturn(true);

        fileInfoService.uploadAvatar("");
        currentUser.logout();
    }
}
