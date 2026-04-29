<template>
  <div class="login-page">
    <div class="login-card">
      <h1 class="login-title">在线挂号系统</h1>
      <div class="tab-bar">
        <span :class="{ active: isLogin }" @click="isLogin = true">登录</span>
        <span :class="{ active: !isLogin }" @click="isLogin = false">注册</span>
      </div>

      <form @submit.prevent="submit" class="login-form">
        <div class="form-group">
          <label>用户名</label>
          <input v-model="form.username" placeholder="请输入用户名" required />
        </div>
        <div class="form-group">
          <label>密码</label>
          <input v-model="form.password" type="password" placeholder="请输入密码" required />
        </div>
        <div class="form-group" v-if="!isLogin">
          <label>手机号</label>
          <input v-model="form.phone" placeholder="请输入手机号" />
        </div>
        <div class="form-group" v-if="!isLogin">
          <label>邮箱</label>
          <input v-model="form.email" placeholder="请输入邮箱" />
        </div>
        <p v-if="error" class="error-msg">{{ error }}</p>
        <button type="submit" class="btn-primary" :disabled="loading">
          {{ loading ? '处理中...' : (isLogin ? '登录' : '注册') }}
        </button>
      </form>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { userApi } from '../api/services'

const router = useRouter()
const isLogin = ref(true)
const loading = ref(false)
const error = ref('')
const form = reactive({ username: '', password: '', phone: '', email: '' })

async function submit() {
  error.value = ''
  loading.value = true
  try {
    const res: any = isLogin.value
      ? await userApi.login({ username: form.username, password: form.password })
      : await userApi.register({ username: form.username, password: form.password, phone: form.phone, email: form.email })
    localStorage.setItem('token', res.data.token)
    localStorage.setItem('userId', String(res.data.userId))
    localStorage.setItem('username', res.data.username)
    router.push('/departments')
  } catch (e: any) {
    error.value = e.message
  } finally {
    loading.value = false
  }
}
</script>

<style scoped>
.login-page { display: flex; justify-content: center; align-items: center; min-height: calc(100vh - 80px); }
.login-card { background: #fff; border-radius: 12px; padding: 40px; width: 400px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); }
.login-title { text-align: center; font-size: 24px; color: #1a73e8; margin-bottom: 24px; }
.tab-bar { display: flex; margin-bottom: 24px; border-bottom: 2px solid #eee; }
.tab-bar span { flex: 1; text-align: center; padding: 10px; cursor: pointer; color: #666; font-size: 15px; }
.tab-bar span.active { color: #1a73e8; border-bottom: 2px solid #1a73e8; margin-bottom: -2px; font-weight: 600; }
.login-form .form-group { margin-bottom: 16px; }
.login-form label { display: block; margin-bottom: 6px; font-size: 13px; color: #555; }
.login-form input { width: 100%; padding: 10px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; outline: none; }
.login-form input:focus { border-color: #1a73e8; box-shadow: 0 0 0 2px rgba(26,115,232,0.2); }
.error-msg { color: #e53935; font-size: 13px; margin-bottom: 12px; }
.btn-primary { width: 100%; padding: 11px; background: #1a73e8; color: #fff; border: none; border-radius: 6px; font-size: 15px; cursor: pointer; }
.btn-primary:hover { background: #1557b0; }
.btn-primary:disabled { background: #93b8f0; cursor: not-allowed; }
</style>
