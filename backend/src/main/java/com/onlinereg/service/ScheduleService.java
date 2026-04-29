package com.onlinereg.service;

import com.onlinereg.dto.ScheduleVO;
import com.onlinereg.entity.Schedule;
import com.onlinereg.exception.BusinessException;
import com.onlinereg.repository.ScheduleRepository;
import org.springframework.stereotype.Service;

import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class ScheduleService {

    private final ScheduleRepository scheduleRepository;

    public ScheduleService(ScheduleRepository scheduleRepository) {
        this.scheduleRepository = scheduleRepository;
    }

    public List<ScheduleVO> listByDoctor(Long doctorId) {
        LocalDate today = LocalDate.now();
        LocalDate endDate = today.plusDays(7);
        return scheduleRepository
                .findByDoctorIdAndScheduleDateBetweenOrderByScheduleDateAscTimeSlotAsc(doctorId, today, endDate)
                .stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    public Schedule getById(Long id) {
        return scheduleRepository.findById(id)
                .orElseThrow(() -> new BusinessException("排班不存在"));
    }

    private ScheduleVO toVO(Schedule schedule) {
        ScheduleVO vo = new ScheduleVO();
        vo.setId(schedule.getId());
        vo.setDoctorId(schedule.getDoctorId());
        vo.setScheduleDate(schedule.getScheduleDate());
        vo.setTimeSlot(schedule.getTimeSlot());
        vo.setTotalQuota(schedule.getTotalQuota());
        vo.setAvailableQuota(schedule.getAvailableQuota());
        vo.setStatus(schedule.getStatus());
        return vo;
    }
}
