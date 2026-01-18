<script setup>
import { ref, onMounted, onUnmounted } from 'vue'
import Shepherd from 'shepherd.js'

const props = defineProps({
  steps: {
    type: Array,
    default: () => []
  }
})

const emit = defineEmits(['close'])

let tour = null

function initTour() {
  // Destroy previous tour if exists
  if (tour) {
    tour.complete()
    tour = null
  }

  if (props.steps.length === 0) return

  tour = new Shepherd.Tour({
    useModalOverlay: false, // Disable modal overlay to allow interaction with elements
    defaultStepOptions: {
      classes: 'shepherd-theme-default shepherd-theme-transparent',
      scrollTo: { behavior: 'smooth', block: 'center' }
    }
  })

  // Add steps
  props.steps.forEach((step, index) => {
    tour.addStep({
      id: step.id,
      title: step.title,
      text: step.text,
      attachTo: step.attachTo,
      beforeShowPromise: () => ensureContextVisible(step.id),
      buttons: [
        {
          action() {
            return tour.back()
          },
          secondary: true,
          text: 'Atrás'
        },
        {
          action() {
            completeStep(step.id)
            return tour.next()
          },
          text: index === props.steps.length - 1 ? 'Terminar' : 'Siguiente'
        }
      ]
    })
  })

  // Handle complete/cancel
  tour.on('complete', () => {
    emit('close')
  })

  tour.on('cancel', () => {
    emit('close')
  })

  // Start tour
  tour.start()
}

async function completeStep(stepId) {
  try {
    await fetch('http://localhost:3000/api/tours/complete', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ step_id: stepId })
    })
  } catch (e) {
    console.warn('Could not mark step as completed:', e)
  }
}

function ensureContextVisible(stepId) {
  return new Promise((resolve) => {
    // For step-2 we need the menu open to show the Config button
    if (stepId === 'step-2') {
      const toggle = document.querySelector('.menu-toggle')
      if (toggle) {
        toggle.click()
        return setTimeout(resolve, 120)
      }
    }

    // For step-3 we need the profile page and input ready
    if (stepId === 'step-3') {
      waitForSelector('.profile-name-input', 1200).then(() => resolve())
      return
    }

    resolve()
  })
}

function waitForSelector(selector, timeout = 1200) {
  return new Promise((resolve) => {
    const start = Date.now()
    const check = () => {
      if (document.querySelector(selector)) {
        resolve()
      } else if (Date.now() - start >= timeout) {
        resolve()
      } else {
        requestAnimationFrame(check)
      }
    }
    check()
  })
}

onMounted(() => {
  initTour()
})

onUnmounted(() => {
  if (tour) {
    tour.complete()
  }
})

// Expose method to parent
defineExpose({
  startTour: initTour
})
</script>

<template>
  <div></div>
</template>

<style>
/* Add custom Shepherd styles for transparent overlay and better positioning */
:global(.shepherd-theme-transparent) {
  background: transparent;
  border: none;
  box-shadow: none;
  padding: 0;
}

:global(.shepherd-element) {
  background: white;
  border: 2px solid #007bff;
  border-radius: 8px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.15);
  max-width: 300px;
  z-index: 10000;
}

:global(.shepherd-element .shepherd-content) {
  padding: 1rem;
}

:global(.shepherd-element header) {
  font-weight: bold;
  color: #007bff;
  margin-bottom: 0.5rem;
}

:global(.shepherd-element .shepherd-text) {
  font-size: 14px;
  color: #333;
  margin-bottom: 1rem;
}

:global(.shepherd-element footer) {
  display: flex;
  gap: 0.5rem;
  justify-content: flex-end;
}

:global(.shepherd-element button) {
  padding: 0.4rem 0.8rem;
  border: 1px solid #007bff;
  background: white;
  color: #007bff;
  border-radius: 4px;
  cursor: pointer;
  font-size: 14px;
}

:global(.shepherd-element button:hover) {
  background: #007bff;
  color: white;
}

:global(.shepherd-element button.secondary) {
  background: #f0f0f0;
  color: #333;
  border-color: #ddd;
}

:global(.shepherd-element button.secondary:hover) {
  background: #e0e0e0;
}
</style>
