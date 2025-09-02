<script setup lang="ts">
import { onMounted, ref } from 'vue'
import { supabase } from '../lib/supabase'

type Project = { id: string; name: string; description: string | null; status: string | null; client_name: string | null }
const loading = ref(true)
const projects = ref<Project[]>([])
const error = ref('')

const showCreate = ref(false)
const form = ref({
  name: '',
  description: '',
  client_name: '',
  client_email: '',
  client_phone: '',
  status: 'active',
})
const submitting = ref(false)

async function load() {
  loading.value = true
  error.value = ''
  const { data, error: e } = await supabase
    .from('projects')
    .select('id,name,description,status,client_name')
    .order('created_at', { ascending: false })
    .limit(50)
  if (e) error.value = e.message
  projects.value = data ?? []
  loading.value = false
}

async function createProject() {
  submitting.value = true
  error.value = ''
  const { error: e } = await supabase.from('projects').insert([form.value])
  submitting.value = false
  if (e) { error.value = e.message; return }
  showCreate.value = false
  form.value = { name: '', description: '', client_name: '', client_email: '', client_phone: '', status: 'active' }
  await load()
}

onMounted(load)
</script>

<template>
  <div class="min-h-screen bg-slate-50 p-6">
    <div class="flex items-center justify-between">
      <h1 class="text-2xl font-semibold">Projects</h1>
      <button class="bg-blue-600 text-white px-4 py-2 rounded-md" @click="showCreate = true">New Project</button>
    </div>

    <p v-if="error" class="mt-4 text-red-600">{{ error }}</p>
    <p v-if="loading" class="mt-4 text-slate-500">Loading...</p>

    <div v-if="!loading" class="mt-6 grid gap-4 md:grid-cols-2 xl:grid-cols-3">
      <div v-for="p in projects" :key="p.id" class="bg-white rounded-xl shadow p-4">
        <div class="flex items-start justify-between">
          <div>
            <div class="font-medium">{{ p.name }}</div>
            <div class="text-xs text-slate-500">{{ p.status || '—' }}</div>
          </div>
        </div>
        <p class="mt-2 text-sm text-slate-600" v-if="p.description">{{ p.description }}</p>
        <p class="mt-1 text-xs text-slate-500" v-if="p.client_name">Client: {{ p.client_name }}</p>
      </div>
      <div v-if="projects.length === 0" class="text-slate-500">No projects yet.</div>
    </div>

    <div v-if="showCreate" class="fixed inset-0 bg-black/40 grid place-items-center">
      <div class="w-full max-w-lg bg-white rounded-xl shadow-xl p-6">
        <h2 class="text-lg font-semibold">Create New Project</h2>
        <div class="mt-4 grid gap-3">
          <input v-model="form.name" class="border rounded-md px-3 py-2" placeholder="Project name" />
          <textarea v-model="form.description" class="border rounded-md px-3 py-2" placeholder="Description" />
          <div class="grid grid-cols-2 gap-3">
            <input v-model="form.client_name" class="border rounded-md px-3 py-2" placeholder="Client name" />
            <input v-model="form.client_email" class="border rounded-md px-3 py-2" placeholder="Client email" />
          </div>
          <div class="grid grid-cols-2 gap-3">
            <input v-model="form.client_phone" class="border rounded-md px-3 py-2" placeholder="Client phone" />
            <select v-model="form.status" class="border rounded-md px-3 py-2">
              <option value="active">Active</option>
              <option value="paused">Paused</option>
              <option value="completed">Completed</option>
            </select>
          </div>
        </div>
        <div class="mt-6 flex justify-end gap-3">
          <button class="px-4 py-2 rounded-md border" @click="showCreate = false">Cancel</button>
          <button :disabled="submitting" class="px-4 py-2 rounded-md bg-blue-600 text-white" @click="createProject">{{ submitting ? 'Creating...' : 'Create' }}</button>
        </div>
      </div>
    </div>
  </div>
</template>
