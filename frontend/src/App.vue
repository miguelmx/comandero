<template>
  <div>
    <h1>Comandero (Scaffold)</h1>
    <div>
      <button @click="load">Cargar desde API</button>
    </div>
    <div v-if="health">Health: {{ health.status }}</div>
    <h2>Users</h2>
    <ul>
      <li v-for="u in users" :key="u.id">{{ u.email }} - status={{ u.status }}</li>
    </ul>
  </div>
</template>

<script>
import axios from 'axios'
export default {
  data() {
  return { health: null, users: [] }
  },
  methods: {
    async load() {
      try {
        const base = import.meta.env.VITE_API_BASE || 'http://localhost:3000'
        this.health = (await axios.get(base + '/health')).data
    this.users = (await axios.get(base + '/users')).data
      } catch (err) {
        console.error(err)
        alert('Error fetching API')
      }
    }
  }
}
</script>
