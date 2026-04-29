<template>
  <div class="page success-page">
    <div class="success-card">
      <div class="success-icon">&#10003;</div>
      <h1>预约成功</h1>
      <div class="appointment-detail" v-if="appointment">
        <div class="detail-row"><label>预约号</label><span class="no-highlight">{{ appointment.appointmentNo }}</span></div>
        <div class="detail-row"><label>科室</label><span>{{ appointment.departmentName }}</span></div>
        <div class="detail-row"><label>医生</label><span>{{ appointment.doctorName }} {{ appointment.doctorTitle }}</span></div>
        <div class="detail-row"><label>就诊人</label><span>{{ appointment.patientName }}</span></div>
        <div class="detail-row"><label>日期</label><span>{{ appointment.appointmentDate }}</span></div>
        <div class="detail-row"><label>时段</label><span>{{ appointment.timeSlot }}</span></div>
        <div class="detail-row"><label>状态</label><span class="status-pending">{{ appointment.status }}</span></div>
      </div>
      <div class="notice">
        <h3>注意事项</h3>
        <ul>
          <li>请携带身份证件按时就诊</li>
          <li>预约后30分钟内可免费取消，超过后不可取消</li>
          <li>如有疑问请咨询医院服务台</li>
        </ul>
      </div>
      <div class="actions">
        <button class="btn-primary" @click="goToAppointments">查看预约记录</button>
        <button class="btn-secondary" @click="goToDepartments">继续预约</button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { appointmentApi } from '../api/services'

const router = useRouter()
const appointment = ref<any>(null)

onMounted(async () => {
  try {
    const res: any = await appointmentApi.list()
    if (res.data && res.data.length > 0) {
      appointment.value = res.data[0]
    }
  } catch {}
})

function goToAppointments() { router.push('/appointments') }
function goToDepartments() { router.push('/departments') }
</script>

<style scoped>
.success-page { display: flex; justify-content: center; }
.success-card { background: #fff; border-radius: 12px; padding: 40px; width: 500px; box-shadow: 0 4px 20px rgba(0,0,0,0.08); text-align: center; }
.success-icon { width: 64px; height: 64px; border-radius: 50%; background: #e8f5e9; color: #43a047; font-size: 32px; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; }
.success-card h1 { font-size: 22px; margin-bottom: 24px; }
.appointment-detail { text-align: left; background: #f8f9fa; border-radius: 8px; padding: 16px; margin-bottom: 16px; }
.detail-row { display: flex; justify-content: space-between; padding: 8px 0; font-size: 14px; border-bottom: 1px solid #eee; }
.detail-row:last-child { border-bottom: none; }
.detail-row label { color: #666; }
.status-pending { color: #ef6c00; font-weight: 600; }
.notice { text-align: left; background: #fff8e1; border-radius: 8px; padding: 16px; margin-bottom: 20px; }
.notice h3 { font-size: 14px; margin-bottom: 8px; color: #f57f17; }
.notice ul { padding-left: 20px; font-size: 13px; color: #666; }
.notice li { margin: 4px 0; }
.actions { display: flex; gap: 12px; }
.actions .btn-primary { flex: 1; }
.btn-secondary { flex: 1; padding: 12px; background: #f5f5f5; color: #333; border: 1px solid #ddd; border-radius: 6px; font-size: 15px; cursor: pointer; }
.btn-secondary:hover { background: #eee; }
</style>
