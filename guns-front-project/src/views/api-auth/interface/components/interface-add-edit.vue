<template>
  <!-- 新增编辑 -->
  <a-modal
    :width="700"
    :maskClosable="false"
    :open="props.visible"
    :confirm-loading="loading"
    :forceRender="true"
    :title="isUpdate ? '编辑接口' : '新建接口'"
    :body-style="{ paddingBottom: '8px', height: '500px', overflowY: 'auto' }"
    @update:open="updateVisible"
    @ok="save"
    @close="updateVisible(false)"
  >
    <InterfaceForm v-model:form="form" ref="InterfaceRef" :isUpdate="isUpdate"></InterfaceForm>
  </a-modal>
</template>

<script setup name="InterfaceAddEdit">
import { ref, onMounted } from 'vue';
import InterfaceForm from './interface-form.vue';
import { message } from 'ant-design-vue';
import { InterfaceApi } from '../api/InterfaceApi';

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
const form = ref({});
// ref
const InterfaceRef = ref(null);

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
  InterfaceApi.detail({ apiClientResourceId: props.data.apiClientResourceId }).then(res => {
    form.value = Object.assign({}, res);
    InterfaceRef.value.setResourceData(form.value);
  });
};

// 更改弹框状态
const updateVisible = value => {
  emits('update:visible', value);
};

// 点击保存
const save = async () => {
  InterfaceRef.value.$refs.formRef.validate().then(async valid => {
    if (valid) {
      // 修改加载框为正在加载
      loading.value = true;

      let result = null;

      // 执行编辑或修改
      if (isUpdate.value) {
        result = InterfaceApi.edit(form.value);
      } else {
        result = InterfaceApi.add(form.value);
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
