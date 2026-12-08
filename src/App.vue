<script setup>
import { ref } from 'vue'

import SearchBar from './components/SearchBar.vue'
import WeatherCardsGrid from './components/WeatherCardsGrid.vue'
import WeatherDetail from './components/WeatherDetail.vue'

const locations = ref([])
const activeCard = ref(null) // holds the currently selected card for detail view

function addLocation(location) {
  // check if the location already exists in the locations array
  if (!locations.value.some((loc) => loc.id === location.id)) {
    locations.value.push(location)
  } else {
    console.log('Location already exists:', location)
  }
}

function openCard(cardData) {
  activeCard.value = cardData
}

function closeCard() {
  activeCard.value = null
}
</script>

<template>
  <header>
    <!-- hide search bar while in detail view -->
    <SearchBar v-if="!activeCard" @location-selected="addLocation" />
  </header>
  <main class="mx-auto max-w-7xl p-4">
    <Transition name="fade" mode="out-in">
      <!-- detail view component receives cached props -->
      <WeatherDetail
        v-if="activeCard"
        :location="activeCard.location"
        :weatherForecast="activeCard.weatherForecast"
        @back="closeCard"
      />

      <!-- Grid component -->
      <WeatherCardsGrid v-else :locations="locations" @select-card="openCard" />
    </Transition>
  </main>
</template>

<style scoped>
.fade-enter-active,
.fade-leave-active {
  transition: opacity 0.2s ease;
}

.fade-enter-from,
.fade-leave-to {
  opacity: 0;
}
</style>
