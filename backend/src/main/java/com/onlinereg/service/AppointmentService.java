package com.onlinereg.service;

import com.onlinereg.dto.AppointmentRequest;
import com.onlinereg.dto.AppointmentVO;
import com.onlinereg.entity.*;
import com.onlinereg.exception.BusinessException;
import com.onlinereg.repository.AppointmentRepository;
import com.onlinereg.repository.ScheduleRepository;
import org.springframework.dao.OptimisticLockingFailureException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;
import java.util.stream.Collectors;

@Service
public class AppointmentService {

    private final AppointmentRepository appointmentRepository;
    private final ScheduleRepository scheduleRepository;
    private final PatientService patientService;
    private final DoctorService doctorService;
    private final DepartmentService departmentService;
    private final ScheduleService scheduleService;

    public AppointmentService(AppointmentRepository appointmentRepository,
                              ScheduleRepository scheduleRepository,
                              PatientService patientService,
                              DoctorService doctorService,
                              DepartmentService departmentService,
                              ScheduleService scheduleService) {
        this.appointmentRepository = appointmentRepository;
        this.scheduleRepository = scheduleRepository;
        this.patientService = patientService;
        this.doctorService = doctorService;
        this.departmentService = departmentService;
        this.scheduleService = scheduleService;
    }

    @Transactional
    public AppointmentVO createAppointment(Long userId, AppointmentRequest request) {
        // 1. 验证就诊人归属
        patientService.verifyPatientOwnership(request.getPatientId(), userId);

        // 2. 获取号源信息（带乐观锁版本）
        Schedule schedule = scheduleService.getById(request.getScheduleId());

        // 3. 校验号源状态
        if ("CLOSED".equals(schedule.getStatus())) {
            throw new BusinessException("该时段已停诊");
        }
        if ("FULL".equals(schedule.getStatus()) || schedule.getAvailableQuota() <= 0) {
            throw new BusinessException("号源已约满");
        }

        // 4. 业务规则：同一就诊人同一科室同一天不能重复预约
        Doctor doctor = doctorService.getById(schedule.getDoctorId());
        Long departmentId = doctor.getDepartmentId();

        boolean exists = appointmentRepository
                .existsByPatientIdAndDepartmentIdAndAppointmentDateAndStatusNot(
                        request.getPatientId(), departmentId,
                        schedule.getScheduleDate(), "CANCELLED");
        if (exists) {
            throw new BusinessException("该就诊人同一天已在同一科室预约过，不能重复预约");
        }

        // 5. 扣减号源（乐观锁重试机制）
        boolean success = tryDeductQuota(schedule);
        if (!success) {
            throw new BusinessException("号源已被抢完，请重新选择");
        }

        // 6. 创建预约记录
        Appointment appointment = new Appointment();
        appointment.setAppointmentNo(generateAppointmentNo());
        appointment.setUserId(userId);
        appointment.setPatientId(request.getPatientId());
        appointment.setDoctorId(schedule.getDoctorId());
        appointment.setScheduleId(schedule.getId());
        appointment.setDepartmentId(departmentId);
        appointment.setAppointmentDate(schedule.getScheduleDate());
        appointment.setTimeSlot(schedule.getTimeSlot());
        appointment.setStatus("PENDING");
        appointmentRepository.save(appointment);

        return toVO(appointment);
    }

    @Transactional
    public void cancelAppointment(Long userId, Long appointmentId) {
        Appointment appointment = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new BusinessException("预约记录不存在"));

        if (!appointment.getUserId().equals(userId)) {
            throw new BusinessException("无权取消此预约");
        }

        if (!"PENDING".equals(appointment.getStatus())) {
            throw new BusinessException("当前预约状态不允许取消");
        }

        // 业务规则：预约后30分钟内可免费取消，超过后不可取消
        LocalDateTime now = LocalDateTime.now();
        if (appointment.getCreatedAt().plusMinutes(30).isBefore(now)) {
            throw new BusinessException("预约已超过30分钟，无法取消");
        }

        // 恢复号源
        Schedule schedule = scheduleService.getById(appointment.getScheduleId());
        schedule.setAvailableQuota(schedule.getAvailableQuota() + 1);
        if ("FULL".equals(schedule.getStatus())) {
            schedule.setStatus("AVAILABLE");
        }
        scheduleRepository.save(schedule);

        // 更新预约状态
        appointment.setStatus("CANCELLED");
        appointment.setCancelTime(now);
        appointmentRepository.save(appointment);
    }

    public List<AppointmentVO> listByUser(Long userId) {
        return appointmentRepository.findByUserIdOrderByCreatedAtDesc(userId).stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    /**
     * 乐观锁扣减号源，最多重试3次
     */
    private boolean tryDeductQuota(Schedule schedule) {
        for (int i = 0; i < 3; i++) {
            try {
                Schedule latest = scheduleRepository.findById(schedule.getId())
                        .orElseThrow(() -> new BusinessException("排班不存在"));
                if (latest.getAvailableQuota() <= 0) {
                    return false;
                }
                latest.setAvailableQuota(latest.getAvailableQuota() - 1);
                if (latest.getAvailableQuota() == 0) {
                    latest.setStatus("FULL");
                }
                scheduleRepository.save(latest);
                return true;
            } catch (OptimisticLockingFailureException e) {
                // 乐观锁冲突，重试
                try {
                    Thread.sleep(50);
                } catch (InterruptedException ignored) {
                    Thread.currentThread().interrupt();
                    return false;
                }
            }
        }
        return false;
    }

    private String generateAppointmentNo() {
        String uuid = UUID.randomUUID().toString().replace("-", "").substring(0, 8).toUpperCase();
        return "GH" + LocalDate.now().toString().replace("-", "") + uuid;
    }

    private AppointmentVO toVO(Appointment appointment) {
        AppointmentVO vo = new AppointmentVO();
        vo.setId(appointment.getId());
        vo.setAppointmentNo(appointment.getAppointmentNo());
        vo.setAppointmentDate(appointment.getAppointmentDate());
        vo.setTimeSlot("MORNING".equals(appointment.getTimeSlot()) ? "上午" : "下午");
        vo.setStatus(translateStatus(appointment.getStatus()));
        vo.setCreatedAt(appointment.getCreatedAt());
        vo.setCancelTime(appointment.getCancelTime());

        // 关联信息
        Patient patient = patientService.getPatientEntity(appointment.getPatientId());
        if (patient != null) {
            vo.setPatientName(patient.getName());
            vo.setPatientIdCard(patient.getIdCard());
        }

        Doctor doctor = doctorService.getById(appointment.getDoctorId());
        vo.setDoctorName(doctor.getName());
        vo.setDoctorTitle(doctor.getTitle());

        Department department = departmentService.getById(appointment.getDepartmentId());
        if (department != null) {
            vo.setDepartmentName(department.getName());
        }

        return vo;
    }

    private String translateStatus(String status) {
        return switch (status) {
            case "PENDING" -> "待就诊";
            case "CANCELLED" -> "已取消";
            case "COMPLETED" -> "已完成";
            default -> status;
        };
    }
}
