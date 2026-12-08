<script setup>
import { ref } from 'vue'
import HourlyCharts from './HourlyCharts.vue'

defineProps({
  location: {
    type: Object,
    required: true,
  },
  weatherForecast: {
    type: Object,
    required: true,
  },
})

defineEmits(['back'])

const activeTab = ref('3-day') // default to 3-day forecast
</script>

<template>
  <section v-if="weatherForecast" class="w-full rounded-xl bg-white p-6 shadow-2xl">
    <button
      class="mb-4 inline-flex items-center rounded-lg bg-indigo-600 px-4 py-2 text-sm font-medium text-white hover:bg-indigo-700"
      @click="$emit('back')"
    >
      ← Back to all locations
    </button>

    <div class="flex flex-col gap-6 md:flex-row md:items-center md:justify-between">
      <div>
        <h2 class="text-3xl font-bold text-gray-900">{{ location.name }}</h2>
        <p class="text-gray-500">{{ location.region }}, {{ location.country }}</p>
        <p class="text-sm text-gray-500">Local Time: {{ weatherForecast.location.localtime }}</p>
      </div>

      <div class="flex items-center gap-4">
        <img
          :src="weatherForecast.current.condition.icon"
          :alt="weatherForecast.current.condition.text"
          class="h-20 w-20"
        />
        <div>
          <div class="text-4xl font-extrabold text-gray-900">
            {{ weatherForecast.current.temp_f }}°F
          </div>
          <div class="text-gray-600">{{ weatherForecast.current.condition.text }}</div>
        </div>
      </div>
    </div>

    <!-- Tab Buttons -->
    <section class="mt-8 border-t pt-6">
      <div class="mb-6 flex gap-4 border-b border-gray-200">
        <button
          type="button"
          class="pb-2 text-lg font-semibold transition-colors"
          :class="
            activeTab === '3-day'
              ? 'border-b-2 border-indigo-600 text-indigo-600'
              : 'text-gray-500 hover:text-gray-700'
          "
          @click="activeTab = '3-day'"
        >
          3-Day Forecast
        </button>
        <button
          type="button"
          class="pb-2 text-lg font-semibold transition-colors"
          :class="
            activeTab === 'hourly'
              ? 'border-b-2 border-indigo-600 text-indigo-600'
              : 'text-gray-500 hover:text-gray-700'
          "
          @click="activeTab = 'hourly'"
        >
          Today's Hourly Forecast
        </button>
      </div>

      <!-- 3-Day Forecast View -->
      <div v-show="activeTab === '3-day'" class="grid grid-cols-1 gap-4 sm:grid-cols-3">
        <div
          v-for="day in weatherForecast.forecast.forecastday"
          :key="day.date"
          class="rounded-lg border border-gray-100 bg-gray-50 p-4 text-center"
        >
          <p class="font-medium text-gray-700">{{ day.date }}</p>
          <img
            :src="day.day.condition.icon"
            :alt="day.day.condition.text"
            class="mx-auto h-12 w-12"
          />
          <p class="text-lg font-bold">{{ day.day.avgtemp_f }}°F</p>
          <p class="text-md text-gray-500">{{ day.day.condition.text }}</p>
          <p class="text-md text-gray-600">
            High: {{ day.day.maxtemp_f }}°F | Low: {{ day.day.mintemp_f }}°F
          </p>
        </div>
      </div>

      <!-- Hourly Forecast View -->
      <div v-show="activeTab === 'hourly'" class="flex flex-col gap-4">
        <div class="flex gap-4 overflow-x-auto pb-4">
          <div
            v-for="hour in weatherForecast.forecast.forecastday[0].hour"
            :key="hour.time_epoch"
            class="flex min-w-25 flex-col items-center rounded-lg border border-gray-100 bg-gray-50 p-3 text-center"
          >
            <p class="text-xs font-semibold text-gray-600">{{ hour.time.split(' ')[1] }}</p>
            <img :src="hour.condition.icon" :alt="hour.condition.text" class="h-10 w-10" />
            <p class="text-sm font-bold text-gray-800">{{ hour.temp_f }}°F</p>
            <p class="text-xs text-gray-500">{{ hour.chance_of_rain }}% rain</p>
          </div>
        </div>
        <HourlyCharts :weatherForecast="weatherForecast" />
      </div>
    </section>
  </section>
</template>
