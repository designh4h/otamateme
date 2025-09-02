import { createRouter, createWebHistory, type RouteRecordRaw } from 'vue-router'

const routes: RouteRecordRaw[] = [
  { path: '/', name: 'landing', component: () => import('./pages/Landing.vue') },
  { path: '/login', name: 'login', component: () => import('./pages/Login.vue') },
  { path: '/app', name: 'dashboard', component: () => import('./pages/Dashboard.vue') },
  { path: '/projects', name: 'projects', component: () => import('./pages/Projects.vue') },
]

export const router = createRouter({
  history: createWebHistory(),
  routes,
})
