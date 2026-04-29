<template>
  <div class="page">
    <h1 class="page-title">我的预约</h1>
    <div class="loading" v-if="loading">加载中...</div>
    <div v-else>
      <div v-if="appointments.length === 0" class="empty">暂无预约记录</div>
      <div class="appointment-list" v-else>
        <div class="appointment-card card" v-for="item in appointments" :key="item.id">
          <div class="appointment-header">
            <span class="dept-name">{{ item.departmentName }}</span>
            <span class="status-tag" :class="'status-' + item.status">{{ item.status }}</span>
          </div>
          <div class="appointment-body">
            <div class="info-row"><label>预约号：</label><span class="no-highlight">{{ item.appointmentNo }}</span></div>
            <div class="info-row"><label>医生：</label><span>{{ item.doctorName }} {{ item.doctorTitle }}</span></div>
            <div class="info-row"><label>就诊人：</label><span>{{ item.patientName }}</span></div>
            <div class="info-row"><label>时间：</label><span>{{ item.appointmentDate }} {{ item.timeSlot }}</span></div>
            <div class="info-row"><label>预约时间：</label><span>{{ item.createdAt }}</span></div>
          </div>
          <div class="appointment-actions" v-if="item.status === '待就诊'">
            <button class="btn-sm btn-danger" @click="cancel(item.id)">取消预约</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { appointmentApi } from '../api/services'

const appointments = ref<any[]>([])
const loading = ref(true)

onMounted(async () => {
  try {
    const res: any = await appointmentApi.list()
    appointments.value = res.data
  } catch {} finally {
    loading.value = false
  }
})

async function cancel(id: number) {
  if (!confirm('确定要取消此预约吗？')) return
  try {
    await appointmentApi.cancel(id)
    appointments.value = appointments.value.map(a => {
      if (a.id === id) a.status = '已取消'
      return a
    })
  } catch (e: any) {
    alert(e.message)
  }
}
</script>

<style scoped>
.appointment-card { margin-bottom: 16px; }
.appointment-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; padding-bottom: 12px; border-bottom: 1px solid #f0f0f0; }
.dept-name { font-weight: 600; font-size: 15px; color: #1a73e8; }
.status-tag { font-size: 12px; padding: 3px 10px; border-radius: 10px; }
.status-待就诊 { background: #fff3e0; color: #ef6c00; }
.status-已取消 { background: #f5f5f5; color: #999; }
.status-已完成 { background: #e8f5e9; color: #43a047; }
.appointment-body .info-row { padding: 4px 0; font-size: 14px; display: flex; }
.appointment-body .info-row label { color: #666; min-width: 80px; flex-shrink: 0; }
.appointment-actions { padding-top: 12px; border-top: 1px solid #f0f0f0; text-align: right; }
.btn-sm { padding: 6px 16px; font-size: 13px; border: none; border-radius: 4px; cursor: pointer; }
.btn-danger { background: #ffebee; color: #e53935; }
.btn-danger:hover { background: #ffcdd2; }
</style>
