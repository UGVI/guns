package com.stylefeng.guns.modular.system.service.impl;

import com.alibaba.fastjson.JSONObject;
import com.stylefeng.guns.common.constant.Enumeration;
import com.stylefeng.guns.common.persistence.dao.UserMapper;
import com.stylefeng.guns.common.persistence.model.User;
import com.stylefeng.guns.modular.system.service.ICustomerDictService;
import com.stylefeng.guns.modular.system.tag.DictKey;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * 字典服务
 *
 * @author lee
 * @version V1.0.0
 * @date 2017/12/18
 */
@Service(value = "customerDictService")
public class CustomerDictServiceImpl implements ICustomerDictService {

    @Autowired
    private UserMapper userMapper;

    @Override
    public List<Enumeration> searchDictByKey(String key, String params) {
        List<Enumeration> list = null;
        switch (key) {
            case DictKey.DICT_SYS_USER:
                list = searchSystemUserList(params);
                break;
        }
        return list;
    }

    private List<Enumeration> searchSystemUserList(String params) {
        Map json = (Map) JSONObject.parse(params);
        List<Enumeration> list = new ArrayList<>();
        List<User> userList = userMapper.selectList(null);
        if (null != userList && 0 != userList.size()) {
            for (User user : userList) {
                Enumeration enumeration = new Enumeration();
                enumeration.setCode(user.getId().toString());
                enumeration.setName(user.getAccount());
                list.add(enumeration);
            }
        }
        return list;
    }
}
