<template>
    <a-modal :width="720" :open="props.visible" mask @update:open="updateVisible" title="个人信息" @ok="save">
        <div class="tabs-list">
            <div :class="['tab-item', { 'tab-active': activeTab === item.key }]" v-for="item in tabList" :key="item.key"
                @click="activeTab = item.key">
                {{ item.title }}
            </div>
        </div>
        <div class="tab-content">
            <template v-if="activeTab == 'base'">
                <UpdateAvatar />
                <UpdateUserInfo :data="userInfo" v-if="userInfo" ref="updateUserInfoRef" />
            </template>
            <template v-if="activeTab == 'password'">
                <UpdatePassword ref="updatePasswordRef" />
            </template>
            <template v-if="activeTab == 'notice'">
                <MyNotice />
            </template>
        </div>
    </a-modal>
</template>

<script setup>
import { ref, defineAsyncComponent, nextTick, onMounted } from 'vue';
import { PersonInfoApi } from '@/views/index/api/PersonInfoApi';

const UpdateAvatar = defineAsyncComponent(() => import('@/views/index/form/update-avatar.vue'));
const UpdatePassword = defineAsyncComponent(() => import('@/views/index/form/update-password.vue'));
const UpdateUserInfo = defineAsyncComponent(() => import('@/views/index/form/update-user-info.vue'));
const MyNotice = defineAsyncComponent(() => import('@/views/index/form/my-notice.vue'));

const props = defineProps({
    visible: {
        type: Boolean,
        default: false
    }
});

const emits = defineEmits(['update:visible']);

const tabList = ref([
    { key: 'base', title: '基本信息' },
    { key: 'password', title: '修改密码' },
    { key: 'notice', title: '我的消息' }
]);

const activeTab = ref('base');

const updatePasswordRef = ref(null);
const updateUserInfoRef = ref(null);
const userInfo = ref(null);

const updateVisible = val => {
    emits('update:visible', val);
};

const save = () => {
    nextTick(() => {
        if (activeTab.value === 'password') {
            updatePasswordRef.value.save();
        } else if (activeTab.value === 'base') {
            updateUserInfoRef.value.save();
        }
    });
};

onMounted(() => {
    getPersonalData();
})

/**
 * 获取个人信息
 */
const getPersonalData = async () => {
    let res = await PersonInfoApi.getUserInfo();
    userInfo.value = res;
};
</script>

<style scoped lang="less">
.tabs-list {
    width: 260px;
    display: flex;
    align-items: center;
    border-radius: 10px;
    border: 1px solid var(--Colors-Border-border-secondary, #E9EAEB);
    background: var(--Colors-Background-bg-secondary_alt, #FAFAFA);
    gap: var(--spacing-xs, 4px);
    padding: 4px;
    margin-bottom: 16px;

    .tab-item {
        cursor: pointer;
        color: var(--character-secondary-45, rgba(0, 0, 0, 0.45));
        font-family: "PingFang SC";
        font-size: 14px;
        font-style: normal;
        font-weight: 600;
        line-height: 22px;
        display: flex;
        height: 36px;
        padding: var(--spacing-md, 8px) var(--spacing-lg, 12px);
        justify-content: center;
        align-items: center;
        gap: var(--spacing-md, 8px);

        &.tab-active {
            color: var(--character-primary-85, rgba(0, 0, 0, 0.85));
            font-family: "PingFang SC";
            font-size: 14px;
            font-style: normal;
            font-weight: 600;
            line-height: 22px;
            border-radius: var(--radius-sm, 6px);
            background: var(--Colors-Background-bg-primary_alt, #FFF);
            box-shadow: 0 1px 3px 0 var(--Colors-Effects-Shadows-shadow-sm_01, rgba(10, 13, 18, 0.10)), 0 1px 2px -1px var(--Colors-Effects-Shadows-shadow-sm_02, rgba(10, 13, 18, 0.10));
        }
    }
}

.tab-content {
    max-height: 55vh;
    height: 55vh;
    overflow: auto;
}
</style>
