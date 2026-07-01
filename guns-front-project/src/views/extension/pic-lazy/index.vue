<template>
  <div class="guns-body guns-body-card">
    <a-card title="图片懒加载" :bordered="false">
      <img v-lazy="LogoImg" alt="" />
    </a-card>
  </div>
</template>

<script setup>
import LogoImg from '@/assets/logo.png';
</script>

<style></style>
