<template>
  <div class="guns-body guns-body-card">
    <a-card title="富文本编辑器" :bordered="false">
      <tinymce-editor v-model:value="dataValue" style="height: 500px;"/>
    </a-card>
  </div>
</template>

<script setup>
import { ref } from 'vue';

const dataValue = ref('');
</script>

<style></style>
