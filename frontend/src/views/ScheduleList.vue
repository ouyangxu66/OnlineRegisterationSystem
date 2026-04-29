<template>
  <div class="page">
    <div class="page-header">
      <router-link :to="'/departments/' + departmentId + '/doctors'" class="back-link">&larr; 返回医生列表</router-link>
      <h1 class="page-title">{{ doctorName }} — 排班表</h1>
      <p class="doc-info">{{ doctorTitle }} | 专长：{{ doctorSpecialty }}</p>
    </div>
    <div class="loading" v-if="loading">加载中...</div>
    <div v-else>
      <div v-if="groupedDates.length === 0" class="empty">暂无排班信息</div>
      <div class="schedule-table" v-else>
        <div class="schedule-row header-row">
          <span class="col-date">日期</span>
          <span class="col-slot">时段</span>
          <span class="col-quota">剩余号源</span>
          <span class="col-action">操作</span>
        </div>
        <div
          v-for="(item, index) in groupedDates"
          :key="index"
          class="schedule-row"
          :class="{ disabled: item.status !== 'AVAILABLE' || item.availableQuota <= 0 }"
        >
          <span class="col-date">{{ formatDate(item.scheduleDate) }}</span>
          <span class="col-slot">{{ item.timeSlot === 'MORNING' ? '上午' : '下午' }}</span>
          <span class="col-quota">
            <span :class="quotaClass(item)">{{ item.availableQuota }}/{{ item.totalQuota }}</span>
          </span>
          <span class="col-action">
            <button
              v-if="item.status === 'AVAILABLE' && item.availableQuota > 0"
              class="btn-sm btn-primary"
              @click="book(item)"
            >预约</button>
            <span v-else class="status-tag">{{ statusText(item) }}</span>
          </span>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { doctorApi, departmentApi } from '../api/services'

const route = useRoute()
const router = useRouter()
const doctorId = Number(route.params.id)
const schedules = ref<any[]>([])
const loading = ref(true)
const doctorName = ref('')
const doctorTitle = ref('')
const doctorSpecialty = ref('')
const departmentId = ref<number>(0)

onMounted(async () => {
  try {
    const res: any = await doctorApi.schedules(doctorId)
    schedules.value = res.data
  } finally {
    loading.value = false
  }
})

function formatDate(dateStr: string) {
  const d = new Date(dateStr)
  const weekdays = ['周日', '周一', '周二', '周三', '周四', '周五', '周六']
  return `${d.getMonth() + 1}/${d.getDate()} ${weekdays[d.getDay()]}`
}

function quotaClass(item: any) {
  if (item.availableQuota <= 0) return 'quota-full'
  if (item.availableQuota <= 3) return 'quota-low'
  return 'quota-ok'
}

function statusText(item: any) {
  if (item.status === 'CLOSED') return '停诊'
  if (item.status === 'FULL' || item.availableQuota <= 0) return '已约满'
  return ''
}

function book(item: any) {
  router.push(`/appointments/create?doctorId=${doctorId}&scheduleId=${item.id}`)
}
</script>

<style scoped>
.doc-info { color: #666; font-size: 14px; margin-top: 4px; }
.schedule-table { background: #fff; border-radius: 8px; overflow: hidden; box-shadow: 0 1px 4px rgba(0,0,0,0.06); }
.schedule-row { display: flex; align-items: center; padding: 14px 20px; border-bottom: 1px solid #f0f0f0; }
.schedule-row:last-child { border-bottom: none; }
.header-row { background: #f8f9fa; font-weight: 600; font-size: 13px; color: #666; }
.schedule-row.disabled { background: #fafafa; }
.schedule-row.disabled .col-date,
.schedule-row.disabled .col-slot { color: #999; }
.col-date { width: 140px; }
.col-slot { width: 80px; }
.col-quota { width: 100px; }
.col-action { flex: 1; text-align: right; }
.quota-ok { color: #43a047; }
.quota-low { color: #ef6c00; }
.quota-full { color: #e53935; }
.status-tag { font-size: 12px; color: #999; padding: 4px 8px; background: #f5f5f5; border-radius: 4px; }
.btn-sm { padding: 6px 16px; font-size: 13px; border: none; border-radius: 4px; cursor: pointer; }
</style>
