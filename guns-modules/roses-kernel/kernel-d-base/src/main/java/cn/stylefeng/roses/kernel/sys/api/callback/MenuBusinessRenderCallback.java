/*
 * Copyright [2020-2030] [https://www.stylefeng.cn]
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Guns采用APACHE LICENSE 2.0开源协议，您在使用过程中，需要注意以下几点：
 *
 * 1.请不要删除和修改根目录下的LICENSE文件。
 * 2.请不要删除和修改Guns源码头部的版权声明。
 * 3.请保留源码和相关描述文件的项目出处，作者声明等。
 * 4.分发源码时候，请注明软件出处 https://gitee.com/stylefeng/guns
 * 5.在修改包名，模块名称，项目代码等时，请注明软件出处 https://gitee.com/stylefeng/guns
 * 6.若您的项目无法满足以上几点，可申请商业授权
 */
package cn.stylefeng.roses.kernel.sys.api.callback;

import cn.stylefeng.roses.kernel.sys.api.pojo.menu.LowCodeBusiness;

import java.util.List;

/**
 * 回调接口
 * <p>
 * 用来获取指定渲染类型下的业务有哪些
 *
 * @author fengshuonan
 * @since 2026/5/19 11:08
 */
public interface MenuBusinessRenderCallback {

    /**
     * 获取低代码渲染的类型
     *
     * @author fengshuonan
     * @since 2026/5/19 11:07
     */
    Integer lowCodeRenderType();

    /**
     * 获取低代码渲染的类型名称
     *
     * @author fengshuonan
     * @since 2026/5/19 11:07
     */
    String lowCodeRenderTypeName();

    /**
     * 获取制定类型下，低代码业务有哪些，可以提供关键字进行筛选搜索
     * <p>
     * 可以通过appId进行筛选
     *
     * @author fengshuonan
     * @since 2026/5/19 11:07
     */
    List<LowCodeBusiness> getBusinessViewList(Long appId, String searchText);

}
