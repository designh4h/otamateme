<script setup lang="ts">
import { ref } from 'vue'
import { supabase } from '../lib/supabase'

const email = ref('')
const password = ref('')
const loading = ref(false)
const error = ref('')

async function signInEmail() {
  try {
    loading.value = true; error.value = ''
    const { error: e } = await supabase.auth.signInWithPassword({ email: email.value, password: password.value })
    if (e) throw e
    location.href = '/app'
  } catch (e: any) {
    error.value = e?.message ?? String(e)
  } finally {
    loading.value = false
  }
}

async function signInGoogle() {
  await supabase.auth.signInWithOAuth({ provider: 'google' })
}
</script>

<template>
  <div class="min-h-screen flex items-center justify-center bg-slate-50 p-6">
    <div class="w-full max-w-md bg-white rounded-xl shadow-xl p-6">
      <div class="w-12 h-12 mx-auto rounded-full bg-slate-900 text-white grid place-items-center">A</div>
      <h2 class="mt-4 text-center text-xl font-semibold">Welcome to AdQuality Pro</h2>
      <p class="text-center text-slate-500 text-sm">Sign in to continue</p>
      <button class="mt-6 w-full border rounded-md py-2" @click="signInGoogle">Continue with Google</button>
      <div class="my-4 text-center text-xs text-slate-400">OR</div>
      <form class="space-y-3" @submit.prevent="signInEmail">
        <input v-model="email" class="w-full border rounded-md px-3 py-2" type="email" placeholder="you@example.com" />
        <input v-model="password" class="w-full border rounded-md px-3 py-2" type="password" placeholder="••••••••" />
        <button :disabled="loading" class="w-full bg-slate-900 text-white rounded-md py-2">{{ loading ? 'Signing in...' : 'Sign in' }}</button>
        <p v-if="error" class="text-red-600 text-sm">{{ error }}</p>
      </form>
    </div>
  </div>
</template>
