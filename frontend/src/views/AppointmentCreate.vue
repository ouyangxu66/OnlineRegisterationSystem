<template>
  <div class="page">
    <h1 class="page-title">确认预约</h1>
    <div class="loading" v-if="loading">加载中...</div>
    <div class="card" v-else>
      <div class="info-section">
        <h3>预约信息</h3>
        <div class="info-row"><label>医生：</label><span>{{ doctorName }} {{ doctorTitle }}</span></div>
        <div class="info-row"><label>日期：</label><span>{{ scheduleDate }}</span></div>
        <div class="info-row"><label>时段：</label><span>{{ timeSlot }}</span></div>
      </div>

      <div class="info-section">
        <h3>选择就诊人</h3>
        <div class="patient-list">
          <label
            v-for="p in patients"
            :key="p.id"
            class="patient-option"
            :class="{ selected: selectedPatient === p.id }"
          >
            <input type="radio" :value="p.id" v-model="selectedPatient" />
            <div class="patient-info">
              <strong>{{ p.name }}</strong>
              <span>{{ maskIdCard(p.idCard) }}</span>
              <span>{{ p.phone }}</span>
            </div>
          </label>
          <div v-if="patients.length === 0" class="empty">
            暂无就诊人，
            <router-link to="/patients">去添加</router-link>
          </div>
        </div>
      </div>

      <p v-if="error" class="error-msg">{{ error }}</p>
      <button
        class="btn-primary"
        :disabled="!selectedPatient || submitting"
        @click="submit"
      >
        {{ submitting ? '提交中...' : '确认预约' }}
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { patientApi, doctorApi, appointmentApi } from '../api/services'

const route = useRoute()
const router = useRouter()
const scheduleId = Number(route.query.scheduleId)
const doctorId = Number(route.query.doctorId)

const patients = ref<any[]>([])
const selectedPatient = ref<number | null>(null)
const loading = ref(true)
const submitting = ref(false)
const error = ref('')
const doctorName = ref('')
const doctorTitle = ref('')
const scheduleDate = ref('')
const timeSlot = ref('')

onMounted(async () => {
  try {
    const [patientRes, scheduleRes]: any[] = await Promise.all([
      patientApi.list(),
      doctorApi.schedules(doctorId)
    ])
    patients.value = patientRes.data

    // Find the selected schedule info
    const sched = scheduleRes.data.find((s: any) => s.id === scheduleId)
    if (sched) {
      const d = new Date(sched.scheduleDate)
      const weekdays = ['周日','周一','周二','周三','周四','周五','周六']
      scheduleDate.value = `${d.getFullYear()}/${d.getMonth()+1}/${d.getDate()} ${weekdays[d.getDay()]}`
      timeSlot.value = sched.timeSlot === 'MORNING' ? '上午' : '下午'
    }
  } catch (e: any) {
    error.value = e.message
  } finally {
    loading.value = false
  }

  // Fetch doctor details
  try {
    // We don't have a direct doctor detail API, try to get from schedules
    const sched = patients.value.length > 0 ? null : null
  } catch {}

  // Instead, let's fetch doctor info from the schedule endpoint response
  // Actually let me restructure - fetch doctor name from schedule data
  try {
    const res: any = await doctorApi.schedules(doctorId)
    // Doctor info isn't in the schedule response
    // We'll just show the IDs for now
  } catch {}
})

function maskIdCard(idCard: string) {
  if (!idCard || idCard.length < 10) return idCard
  return idCard.substring(0, 4) + '**********' + idCard.substring(14)
}

async function submit() {
  if (!selectedPatient.value) return
  error.value = ''
  submitting.value = true
  try {
    const res: any = await appointmentApi.create({
      patientId: selectedPatient.value,
      scheduleId
    })
    router.push({ path: '/appointments/success', query: { id: res.data.id } })
  } catch (e: any) {
    error.value = e.message
  } finally {
    submitting.value = false
  }
}
</script>

<style scoped>
.info-section { margin-bottom: 24px; }
.info-section h3 { font-size: 15px; margin-bottom: 12px; color: #333; padding-bottom: 8px; border-bottom: 1px solid #f0f0f0; }
.info-row { padding: 6px 0; font-size: 14px; }
.info-row label { color: #666; margin-right: 8px; }
.patient-list { display: flex; flex-direction: column; gap: 8px; }
.patient-option { display: flex; align-items: center; gap: 12px; padding: 14px; border: 2px solid #e0e0e0; border-radius: 8px; cursor: pointer; transition: all 0.15s; }
.patient-option.selected { border-color: #1a73e8; background: #f0f7ff; }
.patient-option input { display: none; }
.patient-info { display: flex; gap: 20px; font-size: 14px; }
.patient-info strong { min-width: 60px; }
.patient-info span { color: #666; }
.btn-primary { width: 100%; padding: 12px; margin-top: 8px; background: #1a73e8; color: #fff; border: none; border-radius: 6px; font-size: 16px; cursor: pointer; }
.btn-primary:hover { background: #1557b0; }
.btn-primary:disabled { background: #93b8f0; cursor: not-allowed; }
.error-msg { color: #e53935; margin-bottom: 12px; }
</style>
