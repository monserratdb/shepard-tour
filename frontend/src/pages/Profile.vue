<script setup>
import { reactive } from 'vue'
const props = defineProps({ user: Object })
const emit = defineEmits(['go-landing', 'save-user'])

const form = reactive({ name: props.user?.name || '', email: props.user?.email || '' })

function goBack() {
  emit('go-landing')
}

function save() {
  emit('save-user', { name: form.name, email: form.email })
  emit('go-landing')
}
</script>

<template>
  <div style="max-width:640px;margin:1rem">
    <button @click="goBack">← Volver</button>
    <h2>Configuración de perfil</h2>
    <div style="display:flex;flex-direction:column;gap:0.5rem">
      <label>
        Nombre
        <input v-model="form.name" class="profile-name-input" />
      </label>
      <label>
        Email
        <input v-model="form.email" />
      </label>
      <div style="margin-top:1rem">
        <button @click="save">Guardar</button>
      </div>
    </div>
  </div>
</template>

<style scoped>
input { display:block; padding:0.4rem; width:100%; box-sizing:border-box }
</style>
