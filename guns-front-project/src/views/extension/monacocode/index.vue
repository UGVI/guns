<template>
  <div class="guns-body guns-body-card">
    <a-card title="代码编辑器" :bordered="false">
      <monaco-code-editor style="width: 100%; height: 500px" v-model="dataValue" language="txt"></monaco-code-editor>
    </a-card>
  </div>
</template>

<script setup>
import { ref } from 'vue';

const dataValue = ref('');
</script>

<style></style>
