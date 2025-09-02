import { createRouter, createWebHistory, type RouteRecordRaw } from "vue-router"
import { supabase } from "./lib/supabase"

const routes: RouteRecordRaw[] = [
  { path: "/", name: "landing", component: () => import("./pages/Landing.vue") },
  { path: "/login", name: "login", component: () => import("./pages/Login.vue") },
  { path: "/app", name: "dashboard", component: () => import("./pages/Dashboard.vue") },
  { path: "/projects", name: "projects", component: () => import("./pages/Projects.vue") },
]

export const router = createRouter({
  history: createWebHistory(),
  routes,
})

router.beforeEach(async (to) => {
  const { data } = await supabase.auth.getSession()
  const authed = !!data.session
  const isProtected = to.path.startsWith("/app") || to.path.startsWith("/projects")
  if (!authed && isProtected) return { path: "/login" }
  if (authed && to.path === "/login") return { path: "/app" }
})
