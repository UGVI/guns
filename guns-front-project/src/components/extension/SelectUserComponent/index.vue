<template>
  <div class="wh100">
    <a-input
      v-model:value="dataValueName"
      :disabled="props.readonly || props.disabled"
      class="w-full"
      :style="{ width: props.width }"
      :placeholder="placeholder"
      @focus="inputFocus"
      @blur="inputBlur"
      @change="inputChange"
      @click="inputClick"
    ></a-input>

    <a-form-item-rest>
      <!-- 选择组件 -->
      <Selection
        v-model:visible="visibleSelection"
        v-if="visibleSelection"
        :data="selectedData"
        :showTab="['user']"
        :changeHeight="true"
        title="人员选择"
        :isRadio="isRadio"
        @done="closeSelection"
      ></Selection>
    </a-form-item-rest>
  </div>
</template>

<script setup name="SelectUserComponent">
import { ref, onMounted, watch } from 'vue';
import { CommonApi } from '@/api/CommonApi';

const props = defineProps({
  value: {
    type: [String, Array],
    default: ''
  },
  //是否禁用
  disabled: {
    type: Boolean,
    default: false
  },
  record: {
    type: Object,
    default: {}
  },
  placeholder: {
    type: String,
    default: '请选择'
  },
  // 是否是json格式
  isJson: {
    type: Boolean,
    default: true
  },
  // 是否多选
  multiple: {
    type: Boolean,
    default: false
  },
  // 是否正常保存，不是转json格式
  normal: {
    type: Boolean,
    default: false
  },
  // input宽度
  width: {
    type: String,
    default: '100%'
  },
  // 是否只读
  readonly: {
    type: Boolean,
    default: false
  },
  // ref
  formRef: {
    type: Object,
    default: null
  }
});

const emits = defineEmits(['update:value', 'onChange', 'onClick', 'onBlur', 'onFocus']);

// 是否单选
const isRadio = ref(true);

// 是否自己改变值
const isOwnChange = ref(false);

// 选中的值
const dataValue = ref([]);
// 名称
const dataValueName = ref('');

// 是否显示选人弹框
const visibleSelection = ref(false);

// 选择总数据
const selectedData = ref({
  selectUserList: []
});

onMounted(() => {
  if (props.record?.itemMultipleChoiceFlag || props.multiple) {
    isRadio.value = false;
  } else {
    isRadio.value = true;
  }
  setDataValue();
});

// 设置值
const setDataValue = async () => {
  if (props.isJson) {
    if (props.value) {
      if (isRadio.value) {
        if (isOwnChange.value) return;
        const res = await CommonApi.getUserName({ userId: props.value });
        if (res.data) {
          dataValue.value = [{ id: props.value, name: res.data }];
        }
      } else {
        dataValue.value = props.normal ? dataValue.value : JSON.parse(props.value);
      }
    } else {
      dataValue.value = [];
    }
  } else {
    dataValue.value = props.value ? props.value : [];
  }
  isOwnChange.value = false;
  dataValueName.value = dataValue.value.map(item => item.name).join('；');
};

// 输入框点击
const inputClick = () => {
  if (dataValue.value?.length) {
    selectedData.value.selectUserList = dataValue.value?.map(item => {
      return { bizId: item.id, name: item.name };
    });
  } else {
    selectedData.value.selectUserList = [];
  }
  visibleSelection.value = true;
  emits('onClick', props.record);
};

const inputFocus = () => {
  emits('onFocus', props.record);
}

const inputBlur = () => {
  emits('onBlur', props.record);
}

const inputChange = () => {
  emits('onChange', props.record);
}

// 关闭选人弹框
const closeSelection = data => {
  dataValue.value = data.selectUserList?.map(item => {
    return { id: item.bizId, name: item.name };
  });
  dataValueName.value = data.selectUserList.map(item => item.name).join('；');
  isOwnChange.value = true;
  dataValueChange();
};

// 更改值
const dataValueChange = () => {
  if (props.isJson) {
    let valueData =
      dataValue.value.length > 0
        ? isRadio.value
          ? dataValue.value[0].id
          : props.normal
            ? dataValue.value
            : JSON.stringify(dataValue.value)
        : '';
    emits('update:value', valueData);
    emits('onChange', props.record);
    checkField();
  } else {
    emits('update:value', dataValue.value);
  }
};

// 校验必填
const checkField = async () => {
  if (!props.normal && props.formRef?.validateFields) {
    await props.formRef.validateFields([props.record.fieldCode]);
  }
};

watch(
  () => props.value,
  val => {
    setDataValue();
  },
  { deep: true }
);
</script>

<style></style>
