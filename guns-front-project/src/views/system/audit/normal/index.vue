<template>
  <BusinessLog apiUrl="/auditLog/getNormalLog" fieldBusinessCode="SYSTEM_AUDIT_DEVOPS"/>
</template>

<script setup name="AuditNormal">
import BusinessLog from '@/views/system/backend/log/business-log/index.vue';

defineOptions({
  name: 'AuditNormal',
})
</script>

<style>

</style>
