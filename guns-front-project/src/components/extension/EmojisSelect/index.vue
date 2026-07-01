<template>
  <div class="emojis-select" :style="{
    width: props.width,
    height: props.height,
    backgroundColor: props.iconType == 1 || props.iconType == 3 ? props.iconBackGround : '',
    borderColor: props.iconCode || props.iconFieldId ? 'transparent' : '#e7ebf1'
  }" @click="emojisClick">
    <plus-outlined class="icon-plus" :style="{ fontSize: props.fontSize }"
      v-if="!(props.iconCode || props.iconFieldId)" />
    <div class="icon-plus" :style="{ fontSize: props.fontSize }" v-if="props.iconType == 1 && props.iconCode">{{
      props.iconCode }}</div>
    <img :src="filePreviewUrl + props.iconFieldId" alt="" v-if="props.iconType == 2 && props.iconFieldId" />
    <Icon :icon="props.iconCode" v-if="props.iconType == 3 && props.iconCode" :style="{ fontSize: '40px' }"
      color="#fff" />
    <EmojisModal v-model:visible="showSelect" v-if="showSelect" :data="current" @done="closeSelect" />
  </div>
</template>

<script setup name="EmojisSelect">
import { ref } from 'vue';
import { API_BASE_PREFIX } from '@/config/setting';
import EmojisModal from './emojis-modal.vue';
import { Icon } from '@iconify/vue';

const props = defineProps({
  //宽
  width: { type: String, default: '66px' },
  //高
  height: { type: String, default: '66px' },
  // 字体大小
  fontSize: { type: String, default: '20px' },
  // 图标类型  1、表情； 2、图片
  iconType: { type: Number, default: 1 },
  // 图标编码
  iconCode: { type: String, default: '' },
  // 图标背景色
  iconBackGround: { type: String, default: '' },
  // 文件id
  iconFieldId: { type: String, default: '' }
});

const emits = defineEmits(['update:iconType', 'update:iconCode', 'update:iconFieldId', 'update:iconBackGround']);

// 文件预览地址
const filePreviewUrl = ref(`${API_BASE_PREFIX}/sysFileInfo/public/preview?fileId=`);

const showSelect = ref(false);

const current = ref(null);

// 图标点击
const emojisClick = () => {
  current.value = {
    iconType: props.iconType,
    iconCode: props.iconCode,
    iconBackGround: props.iconBackGround,
    iconFieldId: props.iconFieldId
  };
  showSelect.value = true;
};

// 关闭选择弹框
const closeSelect = data => {
  const { iconType, iconCode, iconBackGround, iconFieldId } = data;
  emits('update:iconType', iconType);
  emits('update:iconCode', iconCode);
  emits('update:iconBackGround', iconBackGround);
  emits('update:iconFieldId', iconFieldId);
};
</script>

<style scoped lang="less">
.emojis-select {
  justify-content: center;
  align-items: center;
  display: flex;
  border-radius: 6px;
  border: 1.5px solid #e7ebf1;
  cursor: pointer;

  .icon-plus {
    color: #828b9a;
  }

  img {
    width: 100%;
    height: 100%;
    border-radius: 6px;
  }
}
</style>
