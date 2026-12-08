<script setup>
import axios from 'axios'

import { ref, onMounted } from 'vue'

const props = defineProps({
  location: {
    type: Object,
    required: true,
  },
})

const emit = defineEmits(['select-card'])

const weatherForecast = ref(null)

async function fetchWeatherForecast(locationId) {
  // API configuration
  const suggestionsAPI = axios.create({
    baseURL: 'https://api.weatherapi.com/v1/forecast.json?key=094305a6867143fb9ee150712260712',
    timeout: 5000,
    headers: {
      'Content-Type': 'application/json',
    },
  })

  // fetch weather forecast from the API
  try {
    const fetchURL = `${suggestionsAPI.defaults.baseURL}&q=id:${locationId}&days=3&aqi=no&alerts=no`
    const response = await suggestionsAPI.get(fetchURL)
    return response.data
  } catch (error) {
    console.error('Error fetching forecast:', error)
  }
}

function handleCardClick() {
  emit('select-card', {
    location: props.location,
    weatherForecast: weatherForecast.value,
  })
}

// fetch the weather forecast when the component is mounted
onMounted(async () => {
  weatherForecast.value = await fetchWeatherForecast(props.location.id)
})
</script>

<template>
  <figure
    v-if="weatherForecast"
    @click="handleCardClick"
    class="rounded-lg shadow-lg transition-transform duration-300 hover:scale-103 hover:cursor-pointer hover:shadow-xl hover:shadow-indigo-600/50"
  >
    <div class="flex justify-between rounded-t-lg bg-amber-600 p-4 text-white">
      <h2 class="text-lg font-semibold">{{ props.location.name }}</h2>
      <p class="text-sm text-white">{{ props.location.region }}</p>
    </div>
    <div class="flex items-center justify-between bg-indigo-600 p-4 font-bold text-white">
      <img
        :src="weatherForecast.current.condition.icon"
        :alt="weatherForecast.current.condition.text"
        class="h-16 w-16"
      />
      <p class="mt-2 text-xl">{{ weatherForecast.current.condition.text }}</p>
      <p class="text-xl">{{ weatherForecast.current.temp_f }}°F</p>
    </div>
    <div class="flex justify-between bg-indigo-600 p-4 text-white">
      <p>High: {{ weatherForecast.forecast.forecastday[0].day.maxtemp_f }}°F</p>
      <p>Low: {{ weatherForecast.forecast.forecastday[0].day.mintemp_f }}°F</p>
    </div>
    <figcaption class="p-4">
      <div class="mt-2 flex justify-between text-sm text-gray-600">
        <span>Humidity: {{ weatherForecast.current.humidity }}%</span>
        <span>Wind: {{ weatherForecast.current.wind_mph }} mph</span>
      </div>
    </figcaption>
  </figure>
</template>
