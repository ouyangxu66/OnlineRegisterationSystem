import { createRouter, createWebHistory } from 'vue-router'

const router = createRouter({
  history: createWebHistory(),
  routes: [
    {
      path: '/login',
      name: 'Login',
      component: () => import('../views/LoginPage.vue')
    },
    {
      path: '/',
      redirect: '/departments'
    },
    {
      path: '/departments',
      name: 'Departments',
      component: () => import('../views/DepartmentList.vue')
    },
    {
      path: '/departments/:id/doctors',
      name: 'Doctors',
      component: () => import('../views/DoctorList.vue')
    },
    {
      path: '/doctors/:id/schedules',
      name: 'Schedules',
      component: () => import('../views/ScheduleList.vue')
    },
    {
      path: '/appointments/create',
      name: 'CreateAppointment',
      component: () => import('../views/AppointmentCreate.vue')
    },
    {
      path: '/appointments/success',
      name: 'AppointmentSuccess',
      component: () => import('../views/AppointmentSuccess.vue')
    },
    {
      path: '/appointments',
      name: 'Appointments',
      component: () => import('../views/AppointmentList.vue')
    },
    {
      path: '/patients',
      name: 'Patients',
      component: () => import('../views/PatientManage.vue')
    }
  ]
})

router.beforeEach((to, _from) => {
  const token = localStorage.getItem('token')
  if (to.path !== '/login' && !token) {
    return '/login'
  }
})

export default router
