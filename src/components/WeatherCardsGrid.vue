<script setup>
import WeatherCard from './WeatherCard.vue'

defineProps({
  locations: {
    type: Array,
    required: true,
  },
})

defineEmits(['select-card'])
</script>

<template>
  <div
    class="grid grid-cols-1 gap-4 sm:grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4"
  >
    <WeatherCard
      v-for="location in locations"
      :key="location.id"
      :location="location"
      @select-card="$emit('select-card', $event)"
    />
  </div>
</template>
