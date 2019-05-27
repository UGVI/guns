package cn.stylefeng.guns.modular.system.service;

import cn.stylefeng.roses.kernel.model.exception.RequestEmptyException;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import cn.stylefeng.guns.base.BaseJunit;
import cn.stylefeng.guns.modular.system.entity.Menu;
import cn.stylefeng.guns.modular.system.mapper.MenuMapper;
import cn.stylefeng.guns.modular.system.model.MenuDto;
import org.junit.Test;
import org.mockito.BDDMockito;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.mock.mockito.MockBean;

import java.util.ArrayList;
import java.util.Collections;

import static org.mockito.ArgumentMatchers.*;

/**
 * @author zhoyq &lt;feedback@zhoyq.com&gt;
 * @date 2019-04-26
 */
public class MenuServiceTest extends BaseJunit {

    @MockBean
    private MenuMapper menuMapper;

    @Autowired
    private MenuService menuService;

    private MenuDto getMenuDto() {
        MenuDto menuDto = new MenuDto();
        menuDto.setCode("123");
        menuDto.setName("123");
        menuDto.setPid(1L);
        menuDto.setMenuFlag("123");
        menuDto.setMenuId(1L);
        menuDto.setUrl("123");
        menuDto.setLevels(1);
        return menuDto;
    }

    private Menu getMenu() {
        Menu menu = new Menu();
        menu.setLevels(1);
        return menu;
    }

    @Test
    public void addMenu(){
        MenuDto menuDto = getMenuDto();
        Menu menu = getMenu();

        BDDMockito.given(menuMapper.insert(any())).willReturn(1);
        BDDMockito.given(menuMapper.selectById(any())).willReturn(menu);

        menuService.addMenu(menuDto);
    }

    @Test(expected = RequestEmptyException.class)
    public void addMenuException(){
        Menu menu = getMenu();
        BDDMockito.given(menuMapper.insert(any())).willReturn(1);
        BDDMockito.given(menuMapper.selectById(any())).willReturn(menu);
        menuService.addMenu(null);
    }

    @Test
    public void updateMenu(){
        Menu menu = getMenu();
        MenuDto menuDto = getMenuDto();
        BDDMockito.given(menuMapper.selectById(any())).willReturn(menu);
        BDDMockito.given(menuMapper.updateById(any())).willReturn(1);
        BDDMockito.given(menuMapper.selectList(any())).willReturn(new ArrayList<>());

        menuService.updateMenu(menuDto);
    }

    @Test(expected = RequestEmptyException.class)
    public void updateMenuException(){
        Menu menu = getMenu();
        BDDMockito.given(menuMapper.selectById(any())).willReturn(menu);
        BDDMockito.given(menuMapper.updateById(any())).willReturn(1);
        BDDMockito.given(menuMapper.selectList(any())).willReturn(new ArrayList<>());

        menuService.updateMenu(null);
    }

    @Test
    public void delMenu(){

        BDDMockito.given(menuMapper.deleteById(anyLong())).willReturn(1);
        BDDMockito.given(menuMapper.deleteRelationByMenu(anyLong())).willReturn(1);

        menuService.delMenu(1L);
    }

    @Test
    public void delMenuContainSubMenus(){
        Menu menu = getMenu();
        BDDMockito.given(menuMapper.selectById(anyLong())).willReturn(menu);
        BDDMockito.given(menuMapper.deleteById(anyLong())).willReturn(1);
        BDDMockito.given(menuMapper.deleteRelationByMenu(anyLong())).willReturn(1);
        BDDMockito.given(menuMapper.selectList(any())).willReturn(new ArrayList<>());

        menuService.delMenuContainSubMenus(1L);
    }

    @Test
    public void selectMenus(){
        BDDMockito.given(menuMapper.selectMenus(any(),anyString(),anyString(),anyLong(),anyString()))
                .willReturn(new Page<>());
        BDDMockito.given(menuMapper.selectById(anyLong()))
                .willReturn(getMenu());

        menuService.selectMenus("","",1L);
    }

    @Test
    public void getMenuIdsByRoleId(){
        BDDMockito.given(menuMapper.getMenuIdsByRoleId(anyLong()))
                .willReturn(new ArrayList<>());

        menuService.getMenuIdsByRoleId(1L);
    }

    @Test
    public void menuTreeList(){
        BDDMockito.given(menuMapper.menuTreeList())
                .willReturn(new ArrayList<>());

        menuService.menuTreeList();
    }

    @Test
    public void menuTreeListByMenuIds(){
        BDDMockito.given(menuMapper.menuTreeListByMenuIds(anyList()))
                .willReturn(new ArrayList<>());

        menuService.menuTreeListByMenuIds(new ArrayList<>());
    }

    @Test
    public void deleteRelationByMenu(){
        BDDMockito.given(menuMapper.deleteRelationByMenu(anyLong()))
                .willReturn(1);

        menuService.deleteRelationByMenu(1L);
    }

    @Test
    public void getResUrlsByRoleId(){
        BDDMockito.given(menuMapper.getResUrlsByRoleId(anyLong()))
                .willReturn(new ArrayList<>());

        menuService.getResUrlsByRoleId(1L);
    }

    @Test
    public void getMenusByRoleIds(){
        BDDMockito.given(menuMapper.getMenusByRoleIds(anyList()))
                .willReturn(new ArrayList<>());

        menuService.getMenusByRoleIds(Collections.singletonList(1L));
    }

    @Test
    public void selectByCode(){
        BDDMockito.given(menuMapper.selectOne(any()))
                .willReturn(new Menu());

        menuService.selectByCode("123");
    }

    @Test
    public void selectMenuTree(){
        BDDMockito.given(menuMapper.selectMenuTree(anyString(),anyString()))
                .willReturn(new ArrayList<>());

        menuService.selectMenuTree("123","");
    }



}
