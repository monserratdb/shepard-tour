<script setup>
import { ref, onMounted } from 'vue'
import Landing from './pages/Landing.vue'
import Profile from './pages/Profile.vue'
import Tour from './components/Tour.vue'

const user = ref({ name: '', email: '' })
const page = ref('landing')
const tourSteps = ref([])
const showTour = ref(false)
const tourRef = ref(null)

async function fetchUser() {
  try {
    const res = await fetch('http://localhost:3000/api/user')
    if (res.ok) user.value = await res.json()
  } catch (e) {
    console.warn('Could not fetch user:', e)
  }
}

async function fetchTourSteps() {
  try {
    const res = await fetch('http://localhost:3000/api/tours')
    if (res.ok) {
      const data = await res.json()
      tourSteps.value = data.pending_steps || []
      showTour.value = tourSteps.value.length > 0
    }
  } catch (e) {
    console.warn('Could not fetch tour steps:', e)
  }
}

async function updateUser(payload) {
  try {
    const res = await fetch('http://localhost:3000/api/user', {
      method: 'PATCH',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(payload),
    })
    if (res.ok) user.value = await res.json()
  } catch (e) {
    console.warn('Could not update user:', e)
  }
}

async function resetTourProgress() {
  try {
    await fetch('http://localhost:3000/api/tours/reset', { method: 'POST' })
  } catch (e) {
    console.warn('Could not reset tour:', e)
  }
}

async function startTour(options = {}) {
  if (options.reset) {
    await resetTourProgress()
  }

  await fetchTourSteps()
  if (!tourSteps.value.length) {
    showTour.value = false
    return
  }

  // Re-mount Tour component to restart
  showTour.value = false
  setTimeout(() => {
    showTour.value = true
  }, 50)
}

onMounted(() => {
  fetchUser()
  fetchTourSteps()
})
</script>

<template>
  <div>
    <Tour ref="tourRef" v-if="showTour" :steps="tourSteps" @close="showTour = false" />
    <component
      :is="page === 'landing' ? Landing : Profile"
      :user="user"
      @go-profile="page = 'profile'"
      @go-landing="page = 'landing'"
      @save-user="updateUser"
      @start-tour="startTour"
    />
  </div>
</template>

<style>
/* Basic layout */
body {
  font-family: system-ui, -apple-system, 'Segoe UI', Roboto, 'Helvetica Neue', Arial;
}
</style>
