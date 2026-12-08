<script setup>
import { computed } from 'vue'
import {
  Chart as ChartJS,
  CategoryScale,
  LinearScale,
  LineController,
  LineElement,
  PointElement,
  Tooltip,
} from 'chart.js'
import { Line } from 'vue-chartjs'

const props = defineProps({
  weatherForecast: {
    type: Object,
    required: true,
  },
})

ChartJS.register(CategoryScale, LinearScale, LineController, LineElement, PointElement, Tooltip)

const hourlyForecast = computed(() => props.weatherForecast.forecast?.forecastday?.[0]?.hour ?? [])

const labels = computed(() => hourlyForecast.value.map((hour) => hour.time.slice(-5)))

const temperatureData = computed(() => ({
  labels: labels.value,
  datasets: [
    {
      label: 'Temperature',
      data: hourlyForecast.value.map((hour) => hour.temp_f),
      borderColor: '#4f46e5',
      backgroundColor: '#4f46e5',
      borderWidth: 2,
      pointRadius: 3,
      pointHoverRadius: 6,
      tension: 0.3,
    },
  ],
}))

const rainfallData = computed(() => ({
  labels: labels.value,
  datasets: [
    {
      label: 'Rainfall',
      data: hourlyForecast.value.map((hour) => hour.precip_in),
      borderColor: '#0284c7',
      backgroundColor: '#0284c7',
      borderWidth: 2,
      pointRadius: 3,
      pointHoverRadius: 6,
      tension: 0.3,
    },
  ],
}))

const temperatureOptions = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: {
    legend: { display: false },
    tooltip: {
      callbacks: {
        label: (context) => `${context.parsed.y} °F`,
      },
    },
  },
  scales: {
    x: {
      grid: { display: false },
      ticks: { autoSkip: true, maxTicksLimit: 8, maxRotation: 0 },
    },
    y: {
      ticks: {
        callback: (value) => `${value}°`,
      },
    },
  },
}

const rainfallOptions = {
  ...temperatureOptions,
  plugins: {
    ...temperatureOptions.plugins,
    tooltip: {
      callbacks: {
        label: (context) => `${context.parsed.y.toFixed(2)} in`,
      },
    },
  },
  scales: {
    ...temperatureOptions.scales,
    y: {
      beginAtZero: true,
      ticks: {
        callback: (value) => `${Number(value).toFixed(2)} in`,
      },
    },
  },
}
</script>

<template>
  <div class="flex w-full min-w-0 flex-col gap-4">
    <section class="min-w-0 rounded-lg border border-gray-100 bg-gray-50 p-3 sm:p-4">
      <h3 class="mb-2 text-sm font-semibold text-gray-700">Hourly temperature (°F)</h3>
      <div v-if="hourlyForecast.length" class="relative h-40 w-full sm:h-48">
        <Line :data="temperatureData" :options="temperatureOptions" />
      </div>
      <p v-else class="text-sm text-gray-500">Hourly forecast is unavailable.</p>
    </section>

    <section class="min-w-0 rounded-lg border border-gray-100 bg-gray-50 p-3 sm:p-4">
      <h3 class="mb-2 text-sm font-semibold text-gray-700">Hourly rainfall (in)</h3>
      <div v-if="hourlyForecast.length" class="relative h-40 w-full sm:h-48">
        <Line :data="rainfallData" :options="rainfallOptions" />
      </div>
      <p v-else class="text-sm text-gray-500">Hourly forecast is unavailable.</p>
    </section>
  </div>
</template>
