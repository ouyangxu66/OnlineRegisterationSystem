package com.onlinereg.repository;

import com.onlinereg.entity.Schedule;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public interface ScheduleRepository extends JpaRepository<Schedule, Long> {
    List<Schedule> findByDoctorIdAndScheduleDateBetweenOrderByScheduleDateAscTimeSlotAsc(
            Long doctorId, LocalDate startDate, LocalDate endDate);

    Optional<Schedule> findByDoctorIdAndScheduleDateAndTimeSlot(
            Long doctorId, LocalDate scheduleDate, String timeSlot);

    @Query("SELECT s FROM Schedule s WHERE s.id = :id AND s.version = :version")
    Optional<Schedule> findByIdAndVersion(@Param("id") Long id, @Param("version") Integer version);
}
