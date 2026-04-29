<template>
  <div class="page">
    <h1 class="page-title">就诊人管理</h1>

    <div class="card add-card">
      <h3>添加就诊人</h3>
      <div class="form-row">
        <input v-model="form.name" placeholder="姓名" class="form-input" />
        <input v-model="form.idCard" placeholder="身份证号" class="form-input" />
        <input v-model="form.phone" placeholder="手机号" class="form-input" />
        <button class="btn-primary" @click="addPatient" :disabled="adding">{{ adding ? '添加中...' : '添加' }}</button>
      </div>
      <p v-if="addError" class="error-msg">{{ addError }}</p>
    </div>

    <div class="loading" v-if="loading">加载中...</div>
    <div v-else>
      <div v-if="patients.length === 0" class="empty">暂无就诊人</div>
      <div class="patient-grid" v-else>
        <div class="card patient-card" v-for="p in patients" :key="p.id">
          <div class="patient-icon">{{ p.name.charAt(0) }}</div>
          <div class="patient-detail">
            <strong>{{ p.name }}</strong>
            <span>{{ maskIdCard(p.idCard) }}</span>
            <span>{{ p.phone }}</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, reactive, onMounted } from 'vue'
import { patientApi } from '../api/services'

const patients = ref<any[]>([])
const loading = ref(true)
const adding = ref(false)
const addError = ref('')
const form = reactive({ name: '', idCard: '', phone: '' })

onMounted(async () => {
  try {
    const res: any = await patientApi.list()
    patients.value = res.data
  } catch {} finally {
    loading.value = false
  }
})

async function addPatient() {
  addError.value = ''
  if (!form.name || !form.idCard || !form.phone) {
    addError.value = '请填写完整信息'
    return
  }
  adding.value = true
  try {
    const res: any = await patientApi.add({ name: form.name, idCard: form.idCard, phone: form.phone })
    patients.value.push(res.data)
    form.name = ''; form.idCard = ''; form.phone = ''
  } catch (e: any) {
    addError.value = e.message
  } finally {
    adding.value = false
  }
}

function maskIdCard(idCard: string) {
  if (!idCard || idCard.length < 10) return idCard
  return idCard.substring(0, 4) + '**********' + idCard.substring(14)
}
</script>

<style scoped>
.add-card { margin-bottom: 20px; }
.add-card h3 { font-size: 15px; margin-bottom: 12px; }
.form-row { display: flex; gap: 10px; flex-wrap: wrap; }
.form-input { flex: 1; min-width: 150px; padding: 9px 12px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; outline: none; }
.form-input:focus { border-color: #1a73e8; }
.btn-primary { padding: 9px 20px; background: #1a73e8; color: #fff; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; white-space: nowrap; }
.btn-primary:disabled { background: #93b8f0; cursor: not-allowed; }
.patient-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 12px; }
.patient-card { display: flex; align-items: center; gap: 16px; }
.patient-icon { width: 44px; height: 44px; border-radius: 50%; background: #e3f2fd; display: flex; align-items: center; justify-content: center; font-size: 18px; color: #1a73e8; flex-shrink: 0; }
.patient-detail { display: flex; flex-direction: column; gap: 2px; }
.patient-detail strong { font-size: 15px; }
.patient-detail span { font-size: 13px; color: #666; }
.error-msg { color: #e53935; font-size: 13px; margin-top: 8px; }
</style>
