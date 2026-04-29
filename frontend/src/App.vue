<template>
  <div id="app-container">
    <header class="app-header" v-if="!isLoginPage">
      <div class="header-content">
        <router-link to="/" class="logo">在线挂号系统</router-link>
        <nav>
          <router-link to="/departments">科室列表</router-link>
          <router-link to="/appointments">我的预约</router-link>
          <router-link to="/patients">就诊人管理</router-link>
          <a href="javascript:void(0)" @click="logout" class="logout-btn">退出登录</a>
        </nav>
      </div>
    </header>
    <main class="app-main">
      <router-view />
    </main>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'

const router = useRouter()
const route = useRoute()

const isLoginPage = computed(() => route.path === '/login')

function logout() {
  localStorage.removeItem('token')
  localStorage.removeItem('userId')
  localStorage.removeItem('username')
  router.push('/login')
}
</script>

<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, "Helvetica Neue", Arial, sans-serif; background: #f0f2f5; color: #333; }
#app-container { min-height: 100vh; }

.app-header {
  background: linear-gradient(135deg, #1a73e8, #1557b0);
  color: #fff;
  padding: 0 24px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.15);
  position: sticky;
  top: 0;
  z-index: 100;
}
.header-content {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  justify-content: space-between;
  align-items: center;
  height: 56px;
}
.logo { color: #fff; font-size: 20px; font-weight: 700; text-decoration: none; }
nav { display: flex; gap: 20px; align-items: center; }
nav a { color: rgba(255,255,255,0.9); text-decoration: none; font-size: 14px; padding: 6px 12px; border-radius: 4px; transition: all 0.2s; }
nav a:hover { background: rgba(255,255,255,0.15); color: #fff; }
.logout-btn { background: rgba(255,255,255,0.15); padding: 6px 16px !important; border-radius: 4px; }

.app-main { max-width: 1200px; margin: 24px auto; padding: 0 16px; }

/* 共用样式 */
.page { margin-bottom: 32px; }
.page-title { font-size: 20px; font-weight: 600; margin-bottom: 20px; color: #222; }
.card { background: #fff; border-radius: 8px; padding: 20px; box-shadow: 0 1px 4px rgba(0,0,0,0.06); }
.card-title { font-size: 16px; font-weight: 600; margin-bottom: 6px; color: #222; }
.card-desc { font-size: 13px; color: #666; line-height: 1.5; }
.loading { text-align: center; padding: 60px 0; color: #999; font-size: 15px; }
.empty { text-align: center; padding: 60px 0; color: #999; font-size: 15px; }
.no-highlight { font-family: 'Courier New', monospace; letter-spacing: 0.5px; }
</style>
