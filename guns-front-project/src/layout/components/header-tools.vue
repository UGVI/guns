<!-- 顶栏右侧区域 -->
<template>
  <div class="guns-admin-header-tool">
    <!-- 公司切换 -->
    <div class="guns-admin-header-tool-item" v-if="companyData?.companyName && !isMobile && !props.type"
      @click="switchCompany">
      <i class="iconfont icon-nav-gongsi f-s-24"></i>
      <span class="company-name">{{ companyData?.companyName }}</span>
    </div>
    <!-- 应用切换 -->
    <div class="guns-admin-header-tool-item" @click="switchApp"
      v-if="!props.type && props.applicationStyle == 'default'">
      <i class="iconfont icon-nav-yingyong f-s-24"></i>
    </div>
    <!-- 语言切换 -->
    <div class="guns-admin-header-tool-item" v-if="SHOW_I18n && !props.type">
      <i18n-icon class="f-s-24" />
    </div>
    <!-- 消息通知 -->
    <div class="guns-admin-header-tool-item" v-if="!props.type">
      <header-notice />
    </div>
    <!-- 用户信息 -->
    <div class="guns-admin-header-tool-item">
      <a-dropdown placement="bottom" :overlay-style="{ minWidth: '152px' }" :trigger="['click']"
        overlayClassName="user-dropdown">
        <div class="guns-admin-header-avatar">
          <img :src="avatarUrl" alt="" class="guns-admin-header-avatar-img" />
          <!-- <a-avatar style="background-color: #6f9ae7">
            {{ setName(loginUser.realName) }}
          </a-avatar> -->
        </div>

        <template #overlay>
          <div class="guns-admin-header-user-menu">
            <div class="user-info">
              <img :src="avatarUrl" alt="" />
              <div class="user-info-content">
                <div class="user-info-name">{{ loginUser?.realName }}</div>
              </div>
            </div>
            <a-menu :selectable="false" @click="onUserDropClick">
              <a-menu-item key="backend" v-if="props.type == 'ai-front'">
                <div class="guns-cell">
                  <icon-font iconClass="icon-menu-yingyongguanli" font-size="20px" color="#000"></icon-font>
                  <div class="guns-cell-content">后台系统</div>
                </div>
              </a-menu-item>
              <a-menu-item key="userinfo" v-if="!props.type">
                <div class="guns-cell">
                  <icon-font iconClass="icon-xiala-gerenxinxi" font-size="20px" color="#000"></icon-font>
                  <div class="guns-cell-content">
                    {{ t('layout.header.userinfo') }}
                  </div>
                </div>
              </a-menu-item>
              <a-menu-item key="password" v-if="!props.type">
                <div class="guns-cell">
                  <icon-font iconClass="icon-xiala-xiugaimima" font-size="20px" color="#000"></icon-font>
                  <div class="guns-cell-content">
                    {{ t('layout.header.password') }}
                  </div>
                </div>
              </a-menu-item>
              <a-menu-item key="theme" v-if="SHOW_THEME && !props.type">
                <div class="guns-cell">
                  <icon-font iconClass="icon-menu-zhutipeizhi" font-size="20px" color="#000"></icon-font>
                  <div class="guns-cell-content">
                    {{ t('layout.header.theme') }}
                  </div>
                </div>
              </a-menu-item>
              <a-menu-item key="logout">
                <div class="guns-cell logout">
                  <icon-font iconClass="icon-xiala-tuichudenglu" font-size="20px" color="#000"></icon-font>
                  <div class="guns-cell-content">
                    {{ t('layout.header.logout') }}
                  </div>
                </div>
              </a-menu-item>
            </a-menu>
          </div>
        </template>
      </a-dropdown>
    </div>
    <!-- 暗黑主题设置 -->
    <!-- <div class="guns-admin-header-tool-item" v-if="props.showDarkMode">
      <a-switch v-model:checked="darkMode" class="dark-switch" @change="darkModeChange" ref="darkSwitchRef">
        <template #checkedChildren><SunOutlined /></template>
        <template #unCheckedChildren><MoonOutlined /></template>
      </a-switch>
    </div> -->
    <!-- 主题设置 -->
    <!-- <div class="guns-admin-header-tool-item" @click="openSetting" v-if="SHOW_THEME && !props.type">
      <i class="iconfont icon-nav-gengduopeizhi f-s-24"></i>
    </div> -->
  </div>
  <!-- 修改密码弹窗 -->
  <password-modal v-model:visible="passwordVisible" />
  <!-- 主题设置抽屉 -->
  <setting-drawer v-model:visible="settingVisible" />
  <!-- 切换应用抽屉 -->
  <app-switch-modal v-if="showAppVisible" v-model:visible="showAppVisible"></app-switch-modal>
  <!-- 切换公司 -->
  <SwitchCompany v-if="showSwitchCompany" v-model:visible="showSwitchCompany" :selectOrgId="companyData.orgId">
  </SwitchCompany>
  <!-- 个人消息 -->
  <UserInfo v-if="showUserInfo" v-model:visible="showUserInfo" />
</template>

<script setup>
import { computed, createVNode, ref, defineAsyncComponent, onMounted } from 'vue';
import { storeToRefs } from 'pinia';
import { useRouter } from 'vue-router';
import { useI18n } from 'vue-i18n';
import I18nIcon from './i18n-icon.vue';
import { ExclamationCircleOutlined } from '@ant-design/icons-vue';
import HeaderNotice from './header-notice.vue';
import PasswordModal from './password-modal.vue';
import SettingDrawer from './setting-drawer.vue';
import { useUserStore } from '@/store/modules/user';
import { logout } from '@/utils/page-tab-util';
import { LoginApi } from '@/views/login/login/api/LoginApi';
import { SSO_FLAG, SHOW_THEME, SHOW_I18n } from '@/config/setting';
import { SsoUtil } from '@/utils/common/sso-util';
import { removeToken } from '@/utils/token-util';
import AppSwitchModal from './app-switch-modal.vue';
import { Modal } from 'ant-design-vue';
import { MoonOutlined, SunOutlined } from '../icons';
import { useThemeStore } from '@/store/modules/theme';

const SwitchCompany = defineAsyncComponent(() => import('@/views/index/components/switch-company.vue'));
const UserInfo = defineAsyncComponent(() => import('./user-info.vue'));

const props = defineProps({
  isMobile: {
    type: Boolean,
    default: false
  },
  type: {
    type: String,
    default: ''
  },
  // 应用配置, default | top
  applicationStyle: {
    type: String,
    default: 'default',
    validator: value => {
      return ['default', 'top'].includes(value);
    }
  },
  showDarkMode: {
    type: Boolean,
    default: false
  }
});

const { push, resolve } = useRouter();
const { t } = useI18n();
const userStore = useUserStore();
const themeStore = useThemeStore();

const { darkMode } = storeToRefs(themeStore);

// 是否显示修改密码弹窗
const passwordVisible = ref(false);

// 是否显示主题设置抽屉
const settingVisible = ref(false);

// 是否显示切换应用抽屉
const showAppVisible = ref(false);

// 是否显示切换公司
const showSwitchCompany = ref(false);

const showUserInfo = ref(false);

const darkSwitchRef = ref(null);

// 当前用户信息
const loginUser = computed(() => userStore.info ?? {});

// 图片地址
const avatarUrl = computed(() => {
  return loginUser.value?.avatarUrl;
});

//当前的公司信息
const companyData = computed(() => {
  let userOrgInfoList = userStore.info.userOrgInfoList;
  let filter = userOrgInfoList.filter(item => item.currentSelectFlag);
  if (filter.length > 0) {
    return filter[0];
  }
});

/* 用户信息下拉点击 */
const onUserDropClick = ({ key }) => {
  if (key === 'userinfo') {
    // const { href } = resolve('/index/personal');
    // window.open(href, '_blank');
    showUserInfo.value = true;
  } else if (key === 'password') {
    passwordVisible.value = true;
  } else if (key === 'profile') {
    push('/personal/info');
  } else if (key === 'logout') {
    // 退出登录
    Modal.confirm({
      title: t('layout.logout.title'),
      content: t('layout.logout.message'),
      icon: createVNode(ExclamationCircleOutlined),
      maskClosable: true,
      onOk: async () => {
        // 如果开启了单点登录，跳转到单点的退出
        // if (SSO_FLAG) {
        //   // 清除token
        //   removeToken();
        //   // 调用sso退出接口
        //   SsoUtil.ssoLogoutRedirect();
        // } else {
        // 调用退出接口
        await LoginApi.logout();
        // 清除缓存token并退出
        logout();
        // }
      }
    });
  } else if (key == 'backend') {
    const resolvedRoute = resolve('/ai/agent/manage');
    const fullUrl = window.location.origin + resolvedRoute.href;
    window.open(fullUrl, '_blank');
  } else if (key == 'theme') {
    openSetting();
  };
}

/* 打开主题设置抽屉 */
const openSetting = () => {
  settingVisible.value = true;
};

// 切换应用
const switchApp = () => {
  showAppVisible.value = true;
};

// 切换公司
const switchCompany = () => {
  showSwitchCompany.value = true;
};

// 设置名称
const setName = realName => {
  let name = realName;
  if (realName && realName.length > 2) {
    name = realName.substr(0, 2);
  }
  return name;
};

const darkModeChange = val => {
  const el = darkSwitchRef.value.$el;
  if (!el) return;
  const isOut = !val;
  document.documentElement.classList.add('disabled-transition');
  el.classList.add('view-transition-trigger');
  el.style.setProperty('view-transition-name', 'view-transition-trigger');
  const rect = el.getBoundingClientRect();
  const x = rect.left + rect.width / 2;
  const y = rect.top + rect.height / 2;
  const endRadius = Math.hypot(Math.max(x, innerWidth - x), Math.max(y, innerHeight - y));
  document
    .startViewTransition(() => changeDarkTheme(val))
    .ready.then(() => {
      const clipPath = [`circle(0px at ${x}px ${y}px)`, `circle(${endRadius}px at ${x}px ${y}px)`];
      const anim = document.documentElement.animate(
        { clipPath: isOut ? [...clipPath].reverse() : clipPath },
        {
          duration: 400,
          easing: 'ease-in',
          pseudoElement: isOut ? `::view-transition-old(root)` : `::view-transition-new(root)`
        }
      );
      anim.onfinish = () => {
        el.style.removeProperty('view-transition-name');
        el.classList.remove('view-transition-trigger');
        document.documentElement.classList.remove('disabled-transition');
      };
    });
};

const changeDarkTheme = isDark => {
  const $html = document.documentElement;
  if ($html) {
    if (isDark) {
      $html.classList.add('dark');
    } else {
      $html.classList.remove('dark');
    }
  }
  themeStore.setDarkMode(isDark);
  // 切换vxe主题
  let vxeTheme = isDark ? 'dark' : 'light';
  document.documentElement.setAttribute('data-vxe-ui-theme', vxeTheme);
};

onMounted(() => {
  if (darkMode.value) changeDarkTheme(darkMode.value);
});
</script>

<style scoped lang="less">
.guns-img {
  width: 16px;
  height: 16px;
  margin-right: 5px;
}

.guns-title {
  font-size: 14px;
}

.company-name {
  font-size: 16px;
  margin-left: 8px;
  cursor: pointer;
}

:deep(.dark-switch .ant-switch-handle) {
  display: none;
}
</style>

<style lang="less">
.user-dropdown {
  top: 57px !important;

  .logout {
    position: relative;
    width: 100%;

    &::after {
      content: '';
      width: calc(100% + 32px);
      height: 1px;
      top: -8px;
      left: -16px;
      right: 0;
      position: absolute;
      background-color: #eee;
    }
  }

  .guns-admin-header-user-menu {
    width: 248px;
    display: flex;
    flex-direction: column;
    background-color: #fff;
    border-radius: 10px;
    overflow: hidden;
    box-shadow: -2px -4px 20px 4px rgba(0, 0, 0, 0.1);
  }

  .user-info {
    width: 100%;
    display: flex;
    align-items: center;
    padding: 16px;
    gap: 16px;
    align-self: stretch;
    border-bottom: 1px solid #eee;
    background: var(--component-background);

    img {
      width: 40px;
      height: 40px;
      border-radius: 50%;
    }

    .user-info-content {
      width: 100%;
      display: flex;
      flex-direction: column;
      gap: 4px;

      .user-info-name {
        color: #272b34;
        font-size: 14px;
        font-style: normal;
        font-weight: 400;
        line-height: normal;
      }
    }
  }

  .ant-dropdown-menu {
    box-shadow: none;
  }

  .ant-menu {
    border-radius: 0 0 12px 12px;
  }

  .ant-dropdown-menu-item {
    height: 38px;
    line-height: 38px;
  }

  .ant-menu-item {
    --primary-2: transparent;
    --primary-1: transparent;
    --primary-color: #000000;

    &:hover {
      background-color: var(--item-hover-bg);
    }
  }
}

.guns-admin-theme-dark {
  .user-info-name {
    color: #fff !important;
  }

  .iconfont {
    color: #fff !important;
  }
}
</style>
