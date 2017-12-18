package com.stylefeng.guns.modular.system.service;

import com.stylefeng.guns.common.constant.Enumeration;

import java.util.List;

/**
 * 字典服务
 *
 * @author lee
 * @version V1.0.0
 * @date 2017/12/18
 */
public interface ICustomerDictService {
    List<Enumeration> searchDictByKey(String key, String params);
}
