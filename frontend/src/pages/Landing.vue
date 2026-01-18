<script setup>
import { ref } from 'vue'
const props = defineProps({ user: Object })
const emit = defineEmits(['go-profile', 'start-tour'])

const menuOpen = ref(false)

function toggleMenu() {
  menuOpen.value = !menuOpen.value
}

function goProfile() {
  menuOpen.value = false
  emit('go-profile')
}

function logout() {
  menuOpen.value = false
  // No real session handling in this demo
  alert('Cerrar sesión (demo)')
}

function startTour() {
  emit('start-tour', { reset: true })
}
</script>

<template>
  <div>
    <header style="display:flex;align-items:center;justify-content:space-between;padding:1rem;border-bottom:1px solid #eee">
      <div>
        <strong>Mi App</strong>
      </div>
      <div style="display:flex;align-items:center;gap:0.75rem">
        <div class="user-info" style="text-align:right">
          <div>{{ props.user.name || 'Sin nombre' }}</div>
          <div style="font-size:0.85rem;color:#666">{{ props.user.email || '' }}</div>
        </div>
        <div style="position:relative">
          <button class="menu-toggle" @click="toggleMenu" aria-haspopup="true">☰</button>
          <div v-if="menuOpen" style="position:absolute;right:0;top:2rem;background:white;border:1px solid #ddd;padding:0.5rem;border-radius:4px;box-shadow:0 4px 12px rgba(0,0,0,0.06)">
            <button class="menu-config" @click="goProfile" style="display:block;padding:0.5rem 1rem;width:100%;text-align:left">Configuración</button>
            <button @click="logout" style="display:block;padding:0.5rem 1rem;width:100%;text-align:left">Cerrar sesión</button>
          </div>
        </div>
      </div>
    </header>

    <main style="padding:1rem">
      <h2>Landing</h2>
      <p>Bienvenido a la landing page demo.</p>
      <button @click="startTour" style="margin-top:1rem;padding:0.5rem 1rem;background:#007bff;color:white;border:none;border-radius:4px;cursor:pointer">Reiniciar Tour</button>
    </main>
  </div>
</template>

<style scoped>
button { cursor: pointer }
</style>
