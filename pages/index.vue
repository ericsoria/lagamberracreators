<script setup lang="ts">
const isCreators = useRequestURL().hostname === 'creators.lagamberra.xyz'
</script>

<template>
  <CreatorsLanding v-if="isCreators" />
  <AgencyLanding v-else />
</template>
