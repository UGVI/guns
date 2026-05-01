package cn.stylefeng.roses.ent.saas.modular.auth.pojo;

import lombok.Data;

import java.util.Set;

/**
 * 功能包的权限信息
 *
 * @author fengshuonan
 * @since 2024-01-21 18:40
 */
@Data
public class PackageAuthInfo {

    /**
     * 功能包包含的所有菜单id
     */
    private Set<Long> menuIdList;

    /**
     * 功能包包含的所有菜单功能id
     */
    private Set<Long> menuOptionIdList;

}
