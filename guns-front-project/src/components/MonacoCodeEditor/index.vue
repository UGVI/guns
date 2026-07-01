<template>
  <div className="editor" ref="monacoCodeEditor"></div>
</template>

<script>
import { defineComponent, ref, toRefs, watch, onMounted, onUnmounted } from 'vue';
import * as monaco from 'monaco-editor';
import editorWorker from 'monaco-editor/esm/vs/editor/editor.worker?worker';
import jsonWorker from 'monaco-editor/esm/vs/language/json/json.worker?worker';
import cssWorker from 'monaco-editor/esm/vs/language/css/css.worker?worker';
import htmlWorker from 'monaco-editor/esm/vs/language/html/html.worker?worker';
import tsWorker from 'monaco-editor/esm/vs/language/typescript/ts.worker?worker';

// 配置 Worker
self.MonacoEnvironment = {
  getWorker: function (_, label) {
    if (label === 'json') {
      return new jsonWorker();
    }
    if (label === 'css' || label === 'scss' || label === 'less') {
      return new cssWorker();
    }
    if (label === 'html' || label === 'handlebars' || label === 'razor') {
      return new htmlWorker();
    }
    if (label === 'typescript' || label === 'javascript') {
      return new tsWorker();
    }
    return new editorWorker();
  }
};

// 用于存储编辑器实例的hints 提示信息
const global = {};

// 获取自定义提示
const getHints = model => {
  let id = model.id.substring(6);
  return (global[id] && global[id].hints) || [];
};

// 获取自定义提示
const getCustomList = model => {
  let id = model.id.substring(6);
  return (global[id] && global[id].customList) || [];
};

// 获取所有语言并加上自定义的自动补全
let languages = monaco.languages.getLanguages();
languages.forEach(lang => {
  // 自动补全
  monaco.languages.registerCompletionItemProvider(lang.id, {
    triggerCharacters: ['#'],
    provideCompletionItems: model => {
      let suggestions = [];
      let hints = getHints(model);
      let customList = getCustomList(model);
      if (hints) {
        hints.map(item => {
          suggestions.push({
            label: item.label ? item.label : item,
            kind: monaco.languages.CompletionItemKind[item.kind ? item.kind : 'Field'], // 用于定义提示的icon，可参照官网进行选择
            quickSuggestions: true,
            insertText: item.insertText ? item.insertText : item, //选择后粘贴到编辑器中的文字
            detail: item.detail ? item.detail : item, // 描述
            documentation: item.documentation ? item.documentation : item // 文档
          });
        });
      }
      if (customList) {
        customList.map(item => {
          suggestions.push({ ...item, kind: monaco.languages.CompletionItemKind[item?.kind ? item.kind : 'Method'] });
        });
      }
      return { suggestions: suggestions };
    }
  });
});

export default defineComponent({
  name: 'MonacoCodeEditor',
  props: {
    modelValue: {
      type: [String, null],
      default: '',
      required: true
    },
    language: {
      type: String,
      default: ''
    },
    hints: {
      type: Array,
      default: () => []
    },
    // 主要配置
    options: {
      type: Object,
      default: () => ({
        wordWrap: 'on', // 自动换行
        selectOnLineNumbers: false,
        roundedSelection: false,
        readOnly: false, // 只读
        cursorStyle: 'line', // 光标样式
        automaticLayout: true, // 自动布局
        glyphMargin: false, // 字形边缘
        useTabStops: false,
        fontSize: 16, // 字体大小
        autoIndent: true, // 自动布局
        minimap: {
          enabled: false // 是否开启小地图
        },
        glyphMargin: false, // 隐藏符号边栏（断点等）
        lineNumbers: 'off', // 隐藏行号
        renderLineHighlight: 'none', // 隐藏当前行高亮
        folding: false, // 隐藏折叠控件
        lineDecorationsWidth: 0, // 设置装饰宽度为0
        scrollBeyondLastLine: false,
        quickSuggestions: true, // 开启提示
        quickSuggestionsDelay: 500, //代码提示延时
        placeholder: '请输入代码...',
        contextmenu: false, // 完全禁用右键菜单
        occurrencesHighlight: false, // 禁用自动匹配高亮
        unicodeHighlight: {
          allowedLocales: {
            'zh-hans': true
          },
          allowedCharacters: {
            '：': true, // 明确允许中文冒号
            '（': true, // 明确允许中文冒号
            '）': true, // 明确允许中文冒号
            '。': true, // 明确允许中文冒号
            '，': true, // 明确允许中文冒号
          }
        }
      })
    },
    scrolling: {
      type: Boolean,
      default: false
    },
    // 最大字符数
    MAX_CHARS: {
      type: Number,
      default: 100000
    },
    // 变量列表
    promptVariableList: {
      type: Array,
      default: []
    },
    customList: {
      type: Array,
      default: []
    },
    theme: {
      type: String,
      default: 'vs', // 可选值: 'vs', 'vs-dark', 'hc-black', 'hc-light'
      validator: value => ['vs', 'vs-dark', 'hc-black', 'hc-light'].includes(value)
    }
  },
  emits: ['update:modelValue'],
  setup(props, { emit }) {
    const { modelValue, language, options, hints, customList, theme } = toRefs(props);
    // 编辑器对象
    let editorInstance = null;
    // 编辑器实例
    const monacoCodeEditor = ref(null);

    // 监听值的变化
    watch(
      () => modelValue.value,
      newValue => {
        if (newValue !== editorInstance.getValue()) {
          editorInstance.setValue(newValue);
          scrollToLatestLine();
        }
      }
    );

    watch(
      () => props.promptVariableList,
      val => {
        if (editorInstance) handleEditorDidMount(editorInstance);
      }
    );

    const layout = () => {
      editorInstance.layout();
    };

    const undo = () => {
      editorInstance.trigger('anyString', 'undo');
      onValueChange();
    };

    const redo = () => {
      editorInstance.trigger('anyString', 'redo');
      onValueChange();
    };

    const languageHandle = languageValue => {
      // 指定后缀文件格式映射语言
      const languageMap = new Map();
      languageMap.set('conf', 'redis');

      let res = undefined;

      //判断是否包含.
      if (languageValue.indexOf('.') !== -1) {
        // 处理语言 支持后缀形式
        const langs = monaco.languages.getLanguages();
        for (let i = 0; i < langs.length; i++) {
          let lang = langs[i];
          // 获取后缀
          const ext = languageValue.substr(languageValue.lastIndexOf('.') + 1);
          const strings = lang.extensions.filter(item => item === '.' + ext);
          if (strings.length > 0) {
            res = lang.id;
            break;
          } else {
            let newVar = languageMap.get(ext);
            if (newVar) {
              res = newVar;
              break;
            }
          }
        }
      }

      if (!res) {
        res = options.value.language ? options.value.language : languageValue;
      }
      return res;
    };

    const getOptions = () => {
      const newOptions = options.value;
      newOptions.language = languageHandle(language.value);
      newOptions.theme = theme.value; // 设置主题

      if (props.readOnly) {
        newOptions.readOnly = true;
      }
      return newOptions;
    };

    // value改变
    const onValueChange = () => {
      // 设置编辑器语言
      emit('update:modelValue', editorInstance.getValue());
    };

    // 编辑器初始化时设置高亮
    const handleEditorDidMount = editorInstance => {
      if (props.promptVariableList?.length == 0) return;
      const paramsList = props.promptVariableList?.map(item => `${item.variableName}`) || [];

      // 注册新语言
      monaco.languages.register({ id: 'log-language' });

      // 定义标记提供者
      monaco.languages.setMonarchTokensProvider('log-language', {
        tokenizer: {
          root: [[createVariableRegex(paramsList), 'timestamp']]
        }
      });

      // 设置主题
      monaco.editor.defineTheme('log-theme', {
        base: 'vs',
        inherit: true,
        rules: [
          {
            token: 'timestamp',
            foreground: '#3f78df',
            background: '#e1f0fa'
          }
        ],
        colors: {}
      });

      // 应用主题和语言
      monaco.editor.setTheme('log-theme');

      editorInstance.getModel().setLanguage('log-language');

      // 2. 动态生成匹配变量的正则表达式
      function createVariableRegex(variables) {
        // 转义特殊字符并按长度降序排序，确保优先匹配更长的变量名
        const escapedVars = variables.map(v => v.replace(/[-\/\\^$*+?.()|[\]{}]/g, '\\$&')).sort((a, b) => b.length - a.length);

        // 创建匹配模式：${var1} 或 ${var2} 等
        return new RegExp(`\\\${(${escapedVars.join('|')})}`, 'g');
      }
    };

    // 组件实例化
    onMounted(() => {
      editorInstance = monaco.editor.create(monacoCodeEditor.value, getOptions());

      handleEditorDidMount(editorInstance);

      // 设置提示
      setPlaceholder(editorInstance);
      // 设置计数器
      setCount(editorInstance);

      // 编辑器赋值
      if (modelValue.value) {
        editorInstance.setValue(modelValue.value);
        scrollToLatestLine();
      }

      editorInstance.onDidChangeModelContent(() => {
        onValueChange();
      });

      // 添加快捷键
      editorInstance.addCommand(monaco.KeyMod.CtrlCmd | monaco.KeyCode.KEY_S, () => {
        emit('update:modelValue', editorInstance.getValue());
      });

      global[editorInstance._id] = Object.assign({}, editorInstance);
      global[editorInstance._id].hints = hints.value;
      global[editorInstance._id].customList = customList.value;
      window.addEventListener('resize', layout);
    });

    const scrollToLatestLine = () => {
      if (props.scrolling) {
        const lineCount = editorInstance.getModel().getLineCount(); // 获取行数
        editorInstance.setPosition({ lineNumber: lineCount, column: 1 }); // 设置光标位置
        editorInstance.revealLine(lineCount); // 显示最后一行
      }
    };

    const setPlaceholder = editorInstance => {
      // 1. 创建 placeholder 元素
      const placeholder = document.createElement('div');
      placeholder.className = 'monaco-placeholder';
      placeholder.textContent = '请输入...';
      placeholder.style.cssText = `
      position: absolute;
      top: 0px;
      left: 0px;
      color: #999;
      pointer-events: none;
      z-index: 1;
    `;

      // 2. 添加到编辑器容器
      editorInstance.getDomNode().appendChild(placeholder);

      // 3. 监听内容变化，动态显示/隐藏 placeholder
      editorInstance.onDidChangeModelContent(() => {
        placeholder.style.display = editorInstance.getValue().trim() ? 'none' : 'block';
      });

      // 4. 初始检查
      placeholder.style.display = editorInstance.getValue().trim() ? 'none' : 'block';
    };

    const setCount = editor => {
      // 1. 等待编辑器完全加载
      const waitForEditorReady = () => {
        return new Promise(resolve => {
          const check = () => {
            const overflowGuard = editor.getDomNode().querySelector('.overflow-guard');
            if (overflowGuard) {
              resolve(overflowGuard);
            } else {
              setTimeout(check, 50);
            }
          };
          check();
        });
      };

      // 2. 创建并添加计数器元素
      const addCharCounter = async () => {
        const overflowGuard = await waitForEditorReady();

        // 创建计数器元素
        const counter = document.createElement('div');
        counter.className = 'monaco-char-counter';
        counter.textContent = `0 / ${props.MAX_CHARS}`;

        // 设置样式
        Object.assign(counter.style, {
          position: 'absolute',
          right: '0px',
          bottom: '-4px',
          padding: '2px 8px',
          fontSize: '12px',
          color: '#666',
          backgroundColor: 'rgba(255, 255, 255, 0.9)',
          borderRadius: '3px',
          zIndex: '10',
          fontFamily: 'inherit'
        });

        // 添加到overflow-guard元素
        overflowGuard.appendChild(counter);

        // 3. 更新计数器函数
        const updateCounter = () => {
          const text = editor.getValue();
          const current = text.length;

          counter.textContent = `${current} / ${props.MAX_CHARS}`;
          counter.style.color = '#A7B0C2';
          counter.style.fontWeight = 'normal';
        };

        // 4. 设置内容变化监听
        editor.onDidChangeModelContent(updateCounter);

        // 5. 初始更新
        updateCounter();

        return counter;
      };

      setupInputLimitation();

      // 6. 启动计数器
      addCharCounter().then(counter => {
        // console.log('字符计数器已添加到.overflow-guard下:', counter);
      });

      // 7. 添加CSS确保不会被编辑器内容遮挡
      const style = document.createElement('style');
      style.textContent = `
          .monaco-editor .overflow-guard {
            position: relative !important;
            overflow: visible !important;
          }
          .monaco-char-counter {
            pointer-events: none; /* 防止干扰编辑器操作 */
          }
        `;
      document.head.appendChild(style);

      // 3. 输入限制逻辑
      function setupInputLimitation() {
        // 允许的特殊按键（删除、导航等）
        const ALLOWED_KEYS = new Set([
          monaco.KeyCode.Backspace,
          monaco.KeyCode.Delete,
          monaco.KeyCode.LeftArrow,
          monaco.KeyCode.RightArrow,
          monaco.KeyCode.UpArrow,
          monaco.KeyCode.DownArrow,
          monaco.KeyCode.Home,
          monaco.KeyCode.End,
          monaco.KeyCode.PageUp,
          monaco.KeyCode.PageDown,
          monaco.KeyCode.Enter,
          monaco.KeyCode.Tab
        ]);

        editor.onKeyDown(e => {
          const text = editor.getValue();
          const hasSelection = !editor.getSelection().isEmpty();

          // 如果已达到限制且不是允许的按键
          if (text.length >= props.MAX_CHARS && !ALLOWED_KEYS.has(e.keyCode) && !(hasSelection && e.keyCode === monaco.KeyCode.KeyA)) {
            // 允许全选
            e.preventDefault();
            e.stopPropagation();
          }
        });
      }
    };

    // 组件销毁
    onUnmounted(() => {
      // 销毁编辑器实例
      editorInstance.dispose();
      global[editorInstance._id] = null;
      window.removeEventListener('resize', layout);
    });

    // 监听主题变化
    watch(
      () => theme.value,
      newTheme => {
        if (editorInstance) {
          monaco.editor.setTheme(newTheme);
        }
      }
    );

    return {
      monacoCodeEditor,
      layout,
      undo,
      redo,
      getOptions,
      onValueChange,
      languageHandle,
      scrollToLatestLine
    };
  }
});
</script>

<style scoped lang="less">
.editor {
  position: relative;
  border: 1px solid #ccc;
  padding: 8px 0px 8px 12px;
}
:deep(.mtk22) {
  border-radius: 6px;
  padding: 2px 0px;
  background: #f2f0ff;
  color: #3f78df;
  font-size: 16px;
  font-style: normal;
  font-weight: 400;
  line-height: normal;
}
</style>
