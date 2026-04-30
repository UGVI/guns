package cn.stylefeng.roses.kernel.dict.api.format;

import cn.hutool.core.convert.Convert;
import cn.hutool.core.util.StrUtil;
import cn.hutool.extra.spring.SpringUtil;
import cn.stylefeng.roses.kernel.dict.api.DictApi;
import cn.stylefeng.roses.kernel.rule.format.BaseSimpleFieldFormatProcess;
import cn.stylefeng.roses.kernel.rule.pojo.dict.SimpleDict;
import com.alibaba.fastjson2.JSON;

import java.util.ArrayList;
import java.util.List;

/**
 * JSON响应对组织字典id的转化
 * <p>
 * 走缓存加速字典名称的获取
 *
 * @author fengshuonan
 * @since 2023/5/4 21:20
 */
public class DictFormatProcess extends BaseSimpleFieldFormatProcess {

    @Override
    public Class<?> getItemClass() {
        return Object.class;
    }

    @Override
    public Object simpleItemFormat(Object businessId) {

        DictApi bean = SpringUtil.getBean(DictApi.class);

        // 目前businessId有3种情况
        // Long，String，数组字符串，下面分别进行判断

        // 1. 如果是Long类型
        if (businessId instanceof Long) {
            Long dictId = Convert.toLong(businessId);
            return bean.getDictNameByDictId(dictId);
        }

        // 2. 如果是字符串，先判断是单纯字符串还是数组字符串
        else if (businessId instanceof String) {

            String dictStringValue = Convert.toStr(businessId);

            // 2.1 如果是单纯字符串，则直接按long返回
            if (!dictStringValue.contains("[") && !dictStringValue.contains("]")) {
                Long dictId = Convert.toLong(dictStringValue);
                return bean.getDictNameByDictId(dictId);
            }

            // 2.2 如果是json，则有两种形式，一种是List<Long>，一种是List<SimpleDict>
            else {

                // 先解析是否包含大括号，带大括号可能是List<SimpleDict>
                if (dictStringValue.contains("{") && dictStringValue.contains("}")) {
                    List<SimpleDict> simpleDictList = JSON.parseArray(dictStringValue, SimpleDict.class);
                    List<String> nameList = simpleDictList.stream().map(SimpleDict::getName).toList();
                    return StrUtil.join(",", nameList);
                }

                // 如果没括号，则可能是List<Long>
                else {
                    List<String> dictNameList = new ArrayList<>();
                    List<Long> dictIdList = JSON.parseArray(dictStringValue, Long.class);
                    for (Long dictId : dictIdList) {
                        dictNameList.add(bean.getDictNameByDictId(dictId));
                    }
                    return StrUtil.join(",", dictNameList);
                }
            }
        }

        return businessId;
    }

}
