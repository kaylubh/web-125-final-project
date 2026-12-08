<script setup>
import axios from 'axios'
import { reactive } from 'vue'

const emit = defineEmits(['locationSelected'])

const searchQuery = reactive({
  query: '',
  timeout: null,
  suggestions: [],
})

function handleSearch() {
  clearTimeout(searchQuery.timeout)
  searchQuery.timeout = setTimeout(() => {
    if (searchQuery.query.trim() !== '') {
      fetchSuggestions(searchQuery.query)
    } else {
      searchQuery.suggestions = [] // Clear suggestions if query is empty
    }
  }, 500) // debounce for 500ms
}

async function fetchSuggestions(query) {
  // API configuration
  const suggestionsAPI = axios.create({
    baseURL: 'https://api.weatherapi.com/v1/search.json?key=094305a6867143fb9ee150712260712&q=',
    timeout: 5000,
    headers: {
      'Content-Type': 'application/json',
    },
  })

  // fetch suggestions from the API
  try {
    const fetchURL = `${suggestionsAPI.defaults.baseURL}${query}`
    const response = await suggestionsAPI.get(fetchURL)
    searchQuery.suggestions = response.data
  } catch (error) {
    console.error('Error fetching suggestions:', error)
  }
}

function handleSuggestionClick(suggestion) {
  emit('locationSelected', suggestion)
  searchQuery.query = '' // Clear the search input
  searchQuery.suggestions = [] // Clear the suggestions list
}
</script>

<template>
  <div class="mx-auto max-w-7xl p-4 text-lg">
    <!-- search field -->
    <form @submit.prevent>
      <div class="flex items-center rounded-lg border border-indigo-600/30 bg-white shadow-lg">
        <i class="fa-solid fa-magnifying-glass p-2 text-indigo-600"></i>
        <input
          v-model="searchQuery.query"
          @input="handleSearch"
          type="text"
          placeholder="Add a location..."
          class="w-full rounded-r-lg border-0 p-2 outline-0 ring-inset focus:ring-2 focus:ring-indigo-600"
        />
      </div>
    </form>
    <!-- search suggestions -->
    <div v-if="searchQuery.suggestions.length > 0" class="my-2 rounded-lg bg-white shadow-lg">
      <div v-for="suggestion in searchQuery.suggestions" :key="suggestion.id">
        <button
          @click="handleSuggestionClick(suggestion)"
          class="my-2 w-full px-3 text-left hover:font-bold hover:text-indigo-600"
        >
          {{ suggestion.name }}, {{ suggestion.region }}, {{ suggestion.country }}
        </button>
      </div>
    </div>
  </div>
</template>
