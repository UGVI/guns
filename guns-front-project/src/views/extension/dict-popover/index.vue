<template>
  <div class="guns-body guns-body-card">
    <a-card title="字典popover" :bordered="false">
      <GunsDictPopover name="性别选择" v-model:value="selectValue" dictTypeId="1348235720908619811" />
    </a-card>
  </div>
</template>

<script setup>
import { ref } from 'vue';

// 选中的值
const selectValue = ref([]);
</script>

<style></style>
