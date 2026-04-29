package com.onlinereg.repository;

import com.onlinereg.entity.Appointment;
import org.springframework.data.jpa.repository.JpaRepository;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface AppointmentRepository extends JpaRepository<Appointment, Long> {
    List<Appointment> findByUserIdOrderByCreatedAtDesc(Long userId);

    Optional<Appointment> findByAppointmentNo(String appointmentNo);

    boolean existsByPatientIdAndDoctorIdAndAppointmentDateAndStatus(
            Long patientId, Long doctorId, LocalDate appointmentDate, String status);

    boolean existsByPatientIdAndDepartmentIdAndAppointmentDateAndStatusNot(
            Long patientId, Long departmentId, LocalDate appointmentDate, String status);

    long countByScheduleIdAndStatusNot(Long scheduleId, String status);
}
