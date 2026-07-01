<template>
  <!-- 新增编辑 -->
  <a-modal
    :width="700"
    :maskClosable="false"
    :open="props.visible"
    :confirm-loading="loading"
    :forceRender="true"
    :title="isUpdate ? '编辑外部应用' : '新建外部应用'"
    :body-style="{ paddingBottom: '8px', height: '610px', overflowY: 'auto' }"
    @update:open="updateVisible"
    @ok="save"
    @close="updateVisible(false)"
  >
    <ExternalAppForm v-model:form="form" ref="appFormRef" :isUpdate="isUpdate"></ExternalAppForm>
  </a-modal>
</template>

<script setup name="ExternalAppAddEdit">
import { ref, onMounted } from 'vue';
import ExternalAppForm from './external-app-form.vue';
import { message } from 'ant-design-vue';
import { ExternalAppApi } from '../api/ExternalAppApi';

const props = defineProps({
  visible: Boolean,
  data: Object
});

const emits = defineEmits(['update:visible', 'done']);
// 弹框加载
const loading = ref(false);
// 是否是编辑状态
const isUpdate = ref(false);
// 表单数据
const form = ref({
  apiClientStatus: 1,
  apiClientSort: 100,
  apiClientTokenExpiration: 7200
});
// ref
const appFormRef = ref(null);

onMounted(() => {
  if (props.data) {
    isUpdate.value = true;
    getDetail();
  } else {
    isUpdate.value = false;
  }
});

// 获取详情
const getDetail = () => {
  ExternalAppApi.detail({ apiClientId: props.data.apiClientId }).then(res => {
    form.value = Object.assign({}, res);
  });
};

// 更改弹框状态
const updateVisible = value => {
  emits('update:visible', value);
};

// 点击保存
const save = async () => {
  appFormRef.value.$refs.formRef.validate().then(async valid => {
    if (valid) {
      // 修改加载框为正在加载
      loading.value = true;

      let result = null;

      // 执行编辑或修改
      if (isUpdate.value) {
        result = ExternalAppApi.edit(form.value);
      } else {
        result = ExternalAppApi.add(form.value);
      }
      result
        .then(async result => {
          // 移除加载框
          loading.value = false;

          // 提示添加成功
          message.success(result.message);
          // 关闭弹框，通过控制visible的值，传递给父组件
          updateVisible(false);

          // 触发父组件done事件
          emits('done');
        })
        .catch(() => {
          loading.value = false;
        });
    }
  });
};
</script>

<style></style>
