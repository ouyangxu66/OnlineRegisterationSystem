<template>
  <div class="page">
    <div class="page-header">
      <router-link :to="'/departments'" class="back-link">&larr; 返回科室列表</router-link>
      <h1 class="page-title">{{ departmentName }} — 医生列表</h1>
    </div>
    <div class="loading" v-if="loading">加载中...</div>
    <div class="card-grid" v-else>
      <div
        class="card doctor-card"
        v-for="doc in doctors"
        :key="doc.id"
        @click="selectDoctor(doc)"
      >
        <div class="doctor-avatar">{{ doc.name.charAt(0) }}</div>
        <div class="doctor-info">
          <h3 class="card-title">{{ doc.name }} <span class="doc-title">{{ doc.title }}</span></h3>
          <p class="card-desc" v-if="doc.specialty"><strong>专长：</strong>{{ doc.specialty }}</p>
          <p class="card-desc" v-if="doc.introduction">{{ doc.introduction }}</p>
        </div>
      </div>
      <div v-if="!loading && doctors.length === 0" class="empty">该科室暂无医生信息</div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { departmentApi } from '../api/services'

const route = useRoute()
const router = useRouter()
const doctors = ref<any[]>([])
const loading = ref(true)
const departmentName = ref('')

onMounted(async () => {
  const deptId = Number(route.params.id)
  try {
    const res: any = await departmentApi.doctors(deptId)
    doctors.value = res.data
  } finally {
    loading.value = false
  }
  // Get department name from previous page data or just use ID
})

function selectDoctor(doc: any) {
  router.push(`/doctors/${doc.id}/schedules`)
}
</script>

<style scoped>
.doctor-card { display: flex; gap: 16px; cursor: pointer; transition: transform 0.15s, box-shadow 0.15s; }
.doctor-card:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0,0,0,0.1); }
.doctor-avatar { width: 56px; height: 56px; border-radius: 50%; background: #e3f2fd; display: flex; align-items: center; justify-content: center; font-size: 22px; color: #1a73e8; flex-shrink: 0; }
.doctor-info { flex: 1; }
.doctor-info .card-title { margin-bottom: 4px; }
.doc-title { font-size: 12px; color: #1a73e8; background: #e3f2fd; padding: 2px 8px; border-radius: 4px; font-weight: 400; }
.page-header { margin-bottom: 20px; }
.back-link { color: #1a73e8; text-decoration: none; font-size: 14px; display: inline-block; margin-bottom: 8px; }
.back-link:hover { text-decoration: underline; }
</style>
