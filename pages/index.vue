<script setup lang="ts">
const url = useRequestURL()
const headers = useRequestHeaders(['host', 'x-forwarded-host', 'x-forwarded-proto'])

const isCreators = url.hostname === 'creators.lagamberra.xyz'

console.log('[Landing] Entorno:', import.meta.server ? 'Servidor' : 'Cliente')
console.log('[Landing] URL:', url.href)
console.log('[Landing] Hostname:', url.hostname)
console.log('[Landing] Host header:', headers.host)
console.log('[Landing] X-Forwarded-Host:', headers['x-forwarded-host'])
console.log('[Landing] X-Forwarded-Proto:', headers['x-forwarded-proto'])
console.log('[Landing] isCreators:', isCreators)
console.log('[Landing] Componente:', isCreators ? 'CreatorsLanding' : 'AgencyLanding')
</script>

<template>
  <CreatorsLanding v-if="isCreators" />
  <AgencyLanding v-else />
</template>