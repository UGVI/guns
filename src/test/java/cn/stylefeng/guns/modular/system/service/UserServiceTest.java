package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.ServiceException;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.User;
import cn.stylefeng.guns.modular.system.mapper.UserMapper;
import cn.stylefeng.guns.modular.system.model.UserDto;
import org.junit.Test;
import org.mockito.BDDMockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class UserServiceTest extends BaseJunit {

    @Autowired
    private UserService userService;

    @MockBean
    private UserMapper userMapper;

    @Test(expected = ServiceException.class)
    public void addUser(){
        UserDto userDto = getUserDto();
        BDDMockito.given(userMapper.getByAccount(anyString()))
                .willReturn(new User());
        BDDMockito.given(userMapper.insert(any()))
                .willReturn(1);

        userService.addUser(userDto);
    }

    private UserDto getUserDto() {
        UserDto userDto = new UserDto();
        userDto.setAccount("123");
        return userDto;
    }
}
