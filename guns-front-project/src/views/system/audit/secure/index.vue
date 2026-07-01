<template>
  <BusinessLog apiUrl="/auditLog/getSecurityLog" fieldBusinessCode="SYSTEM_AUDIT_SECURE"/>
</template>

<script setup name="AuditSecure">
import BusinessLog from '@/views/system/backend/log/business-log/index.vue';

defineOptions({
  name: 'AuditSecure',
})
</script>

<style>

</style>