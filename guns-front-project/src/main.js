import { createApp } from 'vue';
import store from './store';
import i18n from './i18n';
import App from './App.vue';
import router from './router';
import './styles/index.less';
import Antd from 'ant-design-vue';
import './assets/iconfont/iconfont';
import VXETable from 'vxe-table';
import 'vxe-table/lib/style.css'
import directive from './directive/index';
import permission from './utils/permission';
import * as antIcons from '@ant-design/icons-vue';

// json-edit-vue3
import "jsoneditor";

// markdown编辑器
import VueMarkdownEditor from '@kangc/v-md-editor';
import '@kangc/v-md-editor/lib/style/base-editor.css';
import vuepressTheme from '@kangc/v-md-editor/lib/theme/vuepress.js';
import '@kangc/v-md-editor/lib/theme/style/vuepress.css';
import createCopyCodePlugin from '@kangc/v-md-editor/lib/plugins/copy-code/index';
import createKatexPlugin from '@kangc/v-md-editor/lib/plugins/katex/cdn';
import '@kangc/v-md-editor/lib/plugins/copy-code/copy-code.css';
import Prism from 'prismjs';
import VMdPreview from '@kangc/v-md-editor/lib/preview';
import '@kangc/v-md-editor/lib/style/preview.css';
// 引入你所使用的主题 此处以 github 主题为例
import githubTheme from '@kangc/v-md-editor/lib/theme/github';
import '@kangc/v-md-editor/lib/theme/style/github.css';
// highlightjs
import hljs from 'highlight.js';

// STable
import STable from '@surely-vue/table';
import { setLicenseKey } from '@surely-vue/table';
setLicenseKey('df080622d9b28d3b2fc7fb7347b726cdT1JERVI6MTAwMDQ4LEVYUElSWT0xNzI0MTk4NDAwMDAwLERPTUFJTj1zdXJlbHkuY29vbCxVTFRJTUFURT0xLEtFWVZFUlNJT049MQ==');


VMdPreview.use(githubTheme, {
  Hljs: hljs,
}).use(createCopyCodePlugin()).use(createKatexPlugin());

VueMarkdownEditor.use(vuepressTheme, {
  Prism,
}).use(createKatexPlugin());

const app = createApp(App);

app.use(store);
app.use(i18n);
app.use(router);
app.use(permission);
app.use(STable);
app.use(VXETable);
app.use(VMdPreview);
app.use(VueMarkdownEditor);

directive(app);

// 报表必须
// 挂载到 window
window['$vue'] = app

app.use(Antd).mount('#app');

// 注册图标组件到全局
Object.keys(antIcons).forEach(key => {
  app.component(key, antIcons[key]);
});
app.config.globalProperties.$antIcons = antIcons;
