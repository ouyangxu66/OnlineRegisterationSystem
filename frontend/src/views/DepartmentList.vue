<template>
  <div class="page">
    <h1 class="page-title">选择科室</h1>
    <div class="loading" v-if="loading">加载中...</div>
    <div class="card-grid" v-else>
      <div
        class="card department-card"
        v-for="dept in departments"
        :key="dept.id"
        @click="selectDept(dept)"
      >
        <h3 class="card-title">{{ dept.name }}</h3>
        <p class="card-desc">{{ dept.description }}</p>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { departmentApi } from '../api/services'

const router = useRouter()
const departments = ref<any[]>([])
const loading = ref(true)

onMounted(async () => {
  try {
    const res: any = await departmentApi.list()
    departments.value = res.data
  } finally {
    loading.value = false
  }
})

function selectDept(dept: any) {
  router.push(`/departments/${dept.id}/doctors`)
}
</script>

<style scoped>
.card-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 16px; }
.department-card { cursor: pointer; transition: transform 0.15s, box-shadow 0.15s; }
.department-card:hover { transform: translateY(-2px); box-shadow: 0 6px 20px rgba(0,0,0,0.1); }
</style>
