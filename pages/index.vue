<script setup lang="ts">
const hostname = useState('landing-hostname', () => {
  return useRequestURL().hostname
})

const isCreators = computed(() => {
  return hostname.value === 'creators.lagamberra.xyz'
})
</script>

<template>
  <div>
    <!-- Debug temporal -->
    <p>Host: {{ hostname }}</p>
    <p>isCreators: {{ isCreators }}</p>

    <CreatorsLanding v-if="isCreators" />
    <AgencyLanding v-else />
  </div>
</template>
