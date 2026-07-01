<template>
  <div class="guns-layout">
    <div class="guns-layout-content">
      <div class="guns-layout">
        <div class="guns-layout-content-application">
          <div class="content-mian">
            <div class="content-mian-header">
              <div class="header-content">
                <div class="header-content-left">
                  <a-space :size="16">
                    <a-input
                      v-model:value="where.searchText"
                      placeholder="输入应用名称或编码（回车搜索）"
                      @pressEnter="reload"
                      class="search-input"
                    >
                      <template #prefix>
                        <icon-font iconClass="icon-opt-search"></icon-font>
                      </template>
                    </a-input>
                    <a-button class="border-radius" @click="clear">重置</a-button>
                  </a-space>
                </div>
                <div class="header-content-right">
                  <a-space :size="16">
                    <a-button type="primary" class="border-radius" @click="openAddEdit()"><plus-outlined />新建</a-button>
                    <a-dropdown>
                      <template #overlay>
                        <a-menu @click="moreClick">
                          <a-menu-item key="1">
                            <icon-font iconClass="icon-opt-zidingyilie" color="#60666b"></icon-font>
                            <span>自定义列</span>
                          </a-menu-item>
                          <div>
                            <a-menu-item key="2">
                              <icon-font iconClass="icon-opt-shanchu" color="#60666b"></icon-font>
                              <span>批量删除</span>
                            </a-menu-item>
                          </div>
                        </a-menu>
                      </template>
                      <a-button class="border-radius">
                        更多
                        <small-dash-outlined />
                      </a-button>
                    </a-dropdown>
                  </a-space>
                </div>
              </div>
            </div>
            <div class="content-mian-body">
              <div class="table-content">
                <common-table :columns="columns" :where="where" rowId="clientId" ref="tableRef" url="/ssoClient/page">
                  <template #bodyCell="{ column, record }">
                    <!-- 姓名 -->
                    <template v-if="column.dataIndex == 'clientName'">
                      <a @click="openAddEdit(record)">{{ record.clientName }}</a>
                    </template>

                    <!-- 图标 -->
                    <template v-if="column.dataIndex == 'clientLogoFileIdWrapper'">
                      <img :src="record.clientLogoFileIdWrapper" alt="" class="appIconWrapper" />
                    </template>

                    <!-- 类型 -->
                    <template v-if="column.dataIndex == 'loginPageType'">
                      <a-tag color="blue" v-if="record.loginPageType == 1">应用自定义登录界面</a-tag>
                      <a-tag color="red" v-if="record.loginPageType == 2">使用CA服务统一登录界面</a-tag>
                    </template>

                    <template v-if="column.dataIndex == 'unifiedLogoutFlag'">
                      <a-tag color="blue" v-if="record.unifiedLogoutFlag == 'Y'">是</a-tag>
                      <a-tag color="red" v-if="record.unifiedLogoutFlag == 'N'">否</a-tag>
                    </template>

                    <!-- 状态 -->
                    <template v-if="column.dataIndex == 'clientStatus'">
                      <vxe-switch
                        v-model="record.clientStatus"
                        :open-value="1"
                        :close-value="2"
                        @change="clientStatusChange(record)"
                      ></vxe-switch>
                    </template>

                    <!-- 操作 -->
                    <template v-if="column.key == 'action'">
                      <a-space :size="16">
                        <icon-font
                          iconClass="icon-opt-bianji"
                          font-size="24px"
                          title="编辑"
                          color="#60666b"
                          @click="openAddEdit(record)"
                        ></icon-font>
                        <icon-font
                          iconClass="icon-opt-shanchu"
                          font-size="24px"
                          title="删除"
                          color="#60666b"
                          @click="remove(record)"
                        ></icon-font>
                      </a-space>
                    </template>
                  </template>
                </common-table>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 自定义列 -->
    <Custom
      v-model:visible="isShowCustom"
      v-if="isShowCustom"
      :data="columns"
      @done="val => (columns = val)"
      :fieldBusinessCode="fieldBusinessCode"
    />

    <!-- 新增编辑弹框 -->
    <SsoClientAddEdit v-model:visible="showEdit" v-if="showEdit" :data="current" @done="reload" />
  </div>
</template>

<script setup name="SsoClient">
import { SsoClientApi } from './api/SsoClientApi';
import { createVNode, onMounted, ref } from 'vue';
import { message, Modal } from 'ant-design-vue/es';
import SsoClientAddEdit from './components/sso-client-add-edit.vue';
import { ExclamationCircleOutlined } from '@ant-design/icons-vue';
import { CustomApi } from '@/components/common/Custom/api/CustomApi';

defineOptions({
  name: 'SsoClient',
})

// 表格配置
const columns = ref([
  {
    key: 'index',
    title: '序号',
    width: 48,
    align: 'center',
    isShow: true,
    hideInSetting: true,
    customRender: ({ index }) => tableRef.value.tableIndex + index
  },
  {
    dataIndex: 'clientName',
    title: '第三方业务系统名称',
    ellipsis: true,
    width: 200,
    isShow: true
  },
  {
    dataIndex: 'clientLogoFileIdWrapper',
    title: '应用图标',
    ellipsis: true,
    width: 200,
    isShow: true
  },
  {
    dataIndex: 'loginPageType',
    title: '登录页面类型',
    ellipsis: true,
    width: 200,
    isShow: true
  },
  {
    dataIndex: 'unifiedLogoutFlag',
    title: '是否统一退出',
    ellipsis: true,
    width: 200,
    isShow: true
  },
  {
    dataIndex: 'clientStatus',
    title: '状态',
    ellipsis: true,
    width: 200,
    isShow: true
  },

  {
    dataIndex: 'createTime',
    title: '创建时间',
    ellipsis: true,
    width: 200,
    isShow: true
  },
  {
    key: 'action',
    title: '操作',
    width: 100,
    fixed: 'right',
    isShow: true
  }
]);
// ref
const tableRef = ref(null);

// 搜索条件
const where = ref({
  searchText: ''
});

// 是否显示自定义列
const isShowCustom = ref(false);

// 当前行数据
const current = ref(null);

// 是否显示新增编辑弹框
const showEdit = ref(false);

// 业务标识的编码
const fieldBusinessCode = ref('SSO_CLIENT');

onMounted(() => {
  getColumnData();
});

// 获取表格配置
const getColumnData = () => {
  CustomApi.getUserConfig({ fieldBusinessCode: fieldBusinessCode.value }).then(res => {
    if (res.tableWidthJson) {
      columns.value = JSON.parse(res.tableWidthJson);
    }
  });
};

// 更多点击
const moreClick = ({ key }) => {
  if (key == '1') {
    isShowCustom.value = true;
  } else if (key == '2') {
    batchDelete();
  }
};

// 点击搜索
const reload = () => {
  tableRef.value.reload();
};

// 清除搜索条件
const clear = () => {
  where.value.searchText = '';
  reload();
};

// 新增编辑点击
const openAddEdit = record => {
  current.value = record;
  showEdit.value = true;
};

// 删除单个
const remove = record => {
  Modal.confirm({
    title: '提示',
    content: '确定要删除选中的单带登录配置吗?',
    icon: createVNode(ExclamationCircleOutlined),
    maskClosable: true,
    onOk: async () => {
      const res = await SsoClientApi.delete({ clientId: record.clientId });
      message.success(res.message);
      reload();
    }
  });
};

// 批量删除
const batchDelete = () => {
  if (tableRef.value.selectedRowList && tableRef.value.selectedRowList.length == 0) {
    return message.warning('请选择需要删除的单带登录配置');
  }
  Modal.confirm({
    title: '提示',
    content: '确定要删除选中的单带登录配置吗?',
    icon: createVNode(ExclamationCircleOutlined),
    maskClosable: true,
    onOk: async () => {
      const res = await SsoClientApi.batchDelete({ batchDeleteIdList: tableRef.value.selectedRowList });
      message.success(res.message);
      reload();
    }
  });
};

// 切换应用状态
const clientStatusChange = record => {
  SsoClientApi.updateStatus({ clientId: record.clientId, clientStatus: record.clientStatus }).then(res => {
    message.success(res.message);
  });
};
</script>

<style scoped lang="less">
.appIconWrapper {
  width: 22px;
  height: 22px;
}
</style>
