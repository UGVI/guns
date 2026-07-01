<template>
  <a-modal :width="628" :maskClosable="false" centered :open="props.visible" :confirm-loading="loading"
    :forceRender="true" title="添加图标" :body-style="{ padding: '0px' }" @update:open="updateVisible"
    @close="updateVisible(false)">
    <div class="emojis-box">
      <div class="emojis-header">
        <a-tabs v-model:activeKey="form.iconType" class="devops-btn-tabs" @change="iconTypeChange">
          <a-tab-pane :key="1" tab="图标自定义"> </a-tab-pane>
          <a-tab-pane :key="3" tab="icon默认图标"> </a-tab-pane>
          <a-tab-pane :key="2" tab="上传图片"> </a-tab-pane>
        </a-tabs>
      </div>
      <div class="emojis-body" v-if="form.iconType == 1">
        <div class="emojis-search">
          <a-input v-model:value="searchText" @change="search" style="width: 100%" placeholder="请输入关键词（回车搜索）" allowClear
            class="input-grey">
            <template #prefix>
              <icon-font iconClass="icon-opt-search"></icon-font>
            </template>
          </a-input>
        </div>
        <div class="emojis-icon-list">
          <div class="emojis-icon-title">
            <span>图形选择:</span>
            <a @click="radomGenerate">随机生成</a>
          </div>
          <div class="emojis-icon-content">
            <div :class="['emojis-icon-item', { 'emojis-icon-item-active': form.iconCode == eItem.char }]"
              v-for="(eItem, eIndex) in iconList" :key="eIndex" @click="iconClick(eItem)">
              <div class="emojis-icon-item-content" :title="eItem.name">
                {{ eItem.char }}
              </div>
            </div>
          </div>
        </div>
        <div class="emojis-color-list">
          <div class="emojis-icon-title">颜色选择:</div>
          <div class="emojis-icon-content">
            <div :class="['emojis-icon-item', { 'emojis-icon-item-active': form.iconBackGround == color }]"
              v-for="(color, cIndex) in colorList" :key="cIndex" @click="colorClick(color)">
              <div class="emojis-icon-item-content" :style="{ backgroundColor: color }">
                {{ form?.iconCode }}
              </div>
            </div>
          </div>
        </div>
      </div>

      <div class="emojis-body upload-img" v-if="form.iconType == 2">
        <a-upload-dragger v-model:fileList="fileList" :showUploadList="false" :maxCount="1" :action="fileUploadUrl"
          :headers="headers" :before-upload="beforeUpload" @change="uploadChange" name="file">
          <div class="upload-content" v-if="!form.iconFieldId">
            <img src="@/assets/project/picture.svg" alt="" />
            <div class="upload-dian">点击或拖拽文件或文件夹到此处上传</div>
            <div class="upload-tool">支持上传文件格式：png、jpg。文件大小不超过 5M。</div>
          </div>
          <img :src="filePreviewUrl + form.iconFieldId" alt="" v-if="form.iconFieldId" class="preview-img" />
        </a-upload-dragger>
      </div>

      <div class="emojis-body" v-if="form.iconType == 3">
        <div class="emojis-search">
          <a-input v-model:value="searchText" @change="search" style="width: 100%" placeholder="请输入关键词（回车搜索）" allowClear
            class="input-grey">
            <template #prefix>
              <icon-font iconClass="icon-opt-search"></icon-font>
            </template>
          </a-input>
        </div>
        <div class="emojis-icon-list">
          <div class="emojis-icon-title">
            <span>图形选择:</span>
          </div>
          <div class="emojis-icon-content">
            <div :class="['emojis-icon-item', { 'emojis-icon-item-active': form.iconCode == eItem }]"
              v-for="(eItem, eIndex) in iconJson" :key="eIndex" @click="iconClick(eItem, 3)">
              <div class="emojis-icon-item-content" :title="eItem">
                <Icon :icon="eItem" />
              </div>
            </div>
          </div>
        </div>
        <div class="emojis-color-list">
          <div class="emojis-icon-title">颜色选择:</div>
          <div class="emojis-icon-content">
            <div :class="['emojis-icon-item', { 'emojis-icon-item-active': form.iconBackGround == color }]"
              v-for="(color, cIndex) in iconDefaultColorList" :key="cIndex" @click="colorClick(color)">
              <div class="emojis-icon-item-content" :style="{ backgroundColor: color }">
                <span v-if="form.iconType == 1">{{ form?.iconCode }}</span>
                <Icon :icon="form.iconCode" v-if="form.iconType == 3" color="#fff" />
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    <template #footer>
      <a-button class="border-radius grey" @click="updateVisible(false)" :loading="loading" type="link">取消</a-button>
      <a-button class="border-radius" type="primary" @click="save" :loading="loading">确定</a-button>
    </template>
  </a-modal>
</template>

<script setup name="EmojisModal">
import { ref, onMounted } from 'vue';
import { EmojisData } from './emojis';
import { deepClone, getRandomEmojiChar, getRandomColor } from '@/utils/common/util';
import { getToken } from '@/utils/token-util';
import { API_BASE_PREFIX } from '@/config/setting';
import { FileUploadUrl as fileUploadUrlPrefix } from '@/views/system/backend/file/api/FileApi';
import { message } from 'ant-design-vue/es';
import { Icon } from '@iconify/vue';
import lucideJson from '@iconify/json/json/lucide.json';

const props = defineProps({
  visible: Boolean,
  data: Object
});

const emits = defineEmits(['update:visible', 'done']);
// 弹框加载
const loading = ref(false);

const form = ref({});

const searchText = ref('');

// 颜色列表
const colorList = ref(['#FFE6EA', '#FFEEDC', '#FFF9CE', '#EBFFD5', '#E5F4FF', '#DCFEFF', '#F0EDFF', '#EFF1F5', '#FCE7F6', '#E5ECFF']);

const iconDefaultColorList = ref(['#2563EB', '#16A34A', '#D97706', '#DC2626', '#0EA5E9', '#7C3AED', '#E11D48', '#4F46E5', '#334155'])

const iconList = ref([]);
const allIconList = ref([]);

const fileList = ref([]);
// 文件上传地址
const fileUploadUrl = ref(`${API_BASE_PREFIX}${fileUploadUrlPrefix}?secretFlag=N`);
// 文件预览地址
const filePreviewUrl = ref(`${API_BASE_PREFIX}/sysFileInfo/public/preview?fileId=`);

const headers = ref({
  Authorization: getToken()
});

const iconJson = ref([]);

onMounted(async () => {
  form.value = Object.assign({}, props.data);
  getIconList();
  // icon默认图标
  iconJson.value = [
    ...Object.entries(lucideJson.icons).map(([key, val]) => `lucide:${key}`),
  ];
});

// 获取图标列表
const getIconList = () => {
  let arr = [];
  for (let i in EmojisData) {
    let obj = {
      ...EmojisData[i],
      name: i
    };
    arr.push(obj);
  }
  iconList.value = arr;
  allIconList.value = deepClone(arr);
};

// 查询
const search = () => {
  if (form.value.iconType == 1) {
    if (searchText.value) {
      iconList.value = fuzzySearch(searchText.value, allIconList.value);
    } else {
      iconList.value = deepClone(allIconList.value);
    }
  } else if (form.value.iconType == 3) {
    if (searchText.value) {
      const lucideJsonList = [...Object.entries(lucideJson.icons).map(([key, val]) => `${key}`),]
      const searchList = lucideJsonList?.map(item => {
        return {
          name: item,
        }
      })
      const list = fuzzySearch(searchText.value, searchList);
      iconJson.value = list?.map(item => {
        return `lucide:${item.name}`
      })
    } else {
      iconJson.value = deepClone([...Object.entries(lucideJson.icons).map(([key, val]) => `lucide:${key}`)]);
    }
  }
};

const fuzzySearch = (name, dataArr) => {
  // 如果查询字符串为空，则直接返回原数组或空数组，这里选择返回原数组
  if (!name) return dataArr;
  // 将查询字符串统一转换为小写，以便不区分大小写
  const lowerName = name.toLowerCase();
  return dataArr.filter(item => {
    // 假设每个对象都有 name 属性
    // 如果使用 indexOf 查找不到则返回 -1
    return item.name.toLowerCase().includes(lowerName);
  });
};

// 图标选择
const iconClick = (item, iconType = 1) => {
  if (iconType == 1) {
    form.value.iconCode = item.char;
    form.value.iconBackGround = colorList.value[0];
  } else if (iconType == 3) {
    form.value.iconCode = item;
    form.value.iconBackGround = iconDefaultColorList.value[0];
  }

};

// 颜色选择
const colorClick = color => {
  form.value.iconBackGround = color;
};

// 上传之前
const beforeUpload = file => {
  const type = file.type;
  const size = file.size;

  if (size > 1024 * 1024 * 5) {
    message.warning(`图片超出 ${5}M 限制，请重新上传！`);
    return false;
  }
  if (type !== 'image/png' && type !== 'image/jpeg') {
    message.warning('文件格式不符合，请重新上传！');
    return false;
  }
  return true;
};

const uploadChange = info => {
  if (info.file.status === 'done') {
    form.value.iconFieldId = info.file.response.data.fileId;
    message.success(`${info.file.name} 图片上传成功`);
  } else if (info.file.status === 'error') {
    message.error(`${info.file.name} 图片上传失败`);
  }
};

const radomGenerate = () => {
  form.value.iconCode = getRandomEmojiChar();
  form.value.iconBackGround = getRandomColor();
}

const iconTypeChange = () => {
  if (form.value.iconType == 1) {
    form.value.iconCode = getRandomEmojiChar();
    form.value.iconBackGround = getRandomColor();
  } else if (form.value.iconType == 3) {
    form.value.iconCode = iconJson.value[0];
    form.value.iconBackGround = '#2563EB';
  }
}

// 更改弹框状态
const updateVisible = value => {
  emits('update:visible', value);
};

// 点击保存
const save = async () => {
  emits('done', form.value);
  updateVisible(false);
};
</script>

<style scoped lang="less">
.emojis-box {
  width: 100%;
  height: 100%;
  gap: 16px;
  display: flex;
  flex-direction: column;

  .emojis-header {
    display: flex;
    padding: 4px;
    margin: 16px 24px 0 24px;
    align-items: center;
    gap: 8px;
    align-self: stretch;
    border-radius: 6px;
    background: #f6f6f9;
    width: 480px;

    .devops-btn-tabs {
      width: 100%;

      :deep(.ant-tabs-nav-list) {
        width: 100%;
      }

      :deep(.ant-tabs-tab) {
        flex: 1;
      }

      :deep(.ant-tabs-tab-btn) {
        text-align: center;
        width: 100%;
      }

      :deep(.ant-tabs-tab.ant-tabs-tab-active) {
        background: #fff;
        color: #924dff;
        box-shadow: 0px 2px 6px 0px rgba(146, 139, 255, 0.3);
      }
      :deep(.ant-tabs-tab.ant-tabs-tab-active .ant-tabs-tab-btn) {
        background: #fff;
        color: #924dff;
        box-shadow: none;
      }
    }
  }

  .emojis-body {
    flex: 1 0 0;
    width: 100%;
    display: flex;
    flex-direction: column;
    gap: 16px;

    .emojis-search {
      margin: 0 24px;
      width: calc(100% - 48px);
      height: 36px;
    }

    .emojis-icon-list {
      height: 400px;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .emojis-color-list {
      padding-top: 16px;
      margin-bottom: 16px;
      border-top: 1px solid #e7ebf1;
      height: 102px;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .emojis-icon-title {
      color: #515b67;
      font-size: 16px;
      font-weight: 400;
      line-height: normal;
      margin: 0 24px;
      width: calc(100% - 48px);
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .emojis-icon-content {
      flex: 1 0 0;
      overflow-y: auto;
      overflow-x: hidden;
      padding: 0 12px 0 24px;

      .emojis-icon-item {
        float: left;
        display: flex;
        width: 48px;
        height: 48px;
        padding: 8px;
        box-sizing: border-box;
        border-radius: 6px;
        justify-content: center;
        align-items: center;
        cursor: pointer;
        border: 1.5px solid transparent;

        &:hover {
          border-color: #e7ebf1;
        }

        .emojis-icon-item-content {
          width: 100%;
          height: 100%;
          line-height: 150%;
          font-size: 20px;
          text-align: center;
          border-radius: 6px;
          display: flex;
          align-items: center;
          justify-content: center;
        }
      }

      .emojis-icon-item-active {
        border-color: #e7ebf1;
      }
    }
  }

  .upload-img {
    padding: 16px 24px;

    :deep(.ant-upload) {
      display: inline-block;
      height: 320px;
      padding: 0;
      box-sizing: border-box;
      display: flex;
      align-items: center;
      justify-content: center;
      --background-color-light: #fff;

      .preview-img {
        max-width: 100%;
        max-height: calc(100% - 1px);
      }
    }

    .upload-content {
      height: 100%;
      display: flex;
      flex-direction: column;
      align-items: center;
      justify-content: center;

      .upload-dian {
        margin-top: 24px;
        color: #272b34;
        text-align: center;
        font-size: 14px;
        font-weight: 400;
        line-height: normal;
      }

      .upload-tool {
        margin-top: 8px;
        color: #828b9a;
        text-align: center;
        font-size: 14px;
        font-weight: 400;
        line-height: normal;
      }
    }
  }
}

:deep(.ant-tabs-ink-bar) {
  display: none !important;
}

:deep(.ant-tabs-nav-operations) {
  display: none !important;
}
</style>
