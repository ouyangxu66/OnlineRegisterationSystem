import api from './index'

export interface LoginRequest { username: string; password: string }
export interface RegisterRequest { username: string; password: string; phone?: string; email?: string }
export interface PatientRequest { name: string; idCard: string; phone: string }
export interface AppointmentRequest { patientId: number; scheduleId: number }

export const userApi = {
  login: (data: LoginRequest) => api.post('/user/login', data),
  register: (data: RegisterRequest) => api.post('/user/register', data)
}

export const departmentApi = {
  list: () => api.get('/departments'),
  doctors: (id: number) => api.get(`/departments/${id}/doctors`)
}

export const doctorApi = {
  schedules: (id: number) => api.get(`/doctors/${id}/schedules`)
}

export const patientApi = {
  list: () => api.get('/patients'),
  add: (data: PatientRequest) => api.post('/patients', data)
}

export const appointmentApi = {
  create: (data: AppointmentRequest) => api.post('/appointments', data),
  list: () => api.get('/appointments'),
  cancel: (id: number) => api.put(`/appointments/${id}/cancel`)
}
