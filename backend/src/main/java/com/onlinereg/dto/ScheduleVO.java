package com.onlinereg.dto;

import lombok.Data;
import java.time.LocalDate;

@Data
public class ScheduleVO {
    private Long id;
    private Long doctorId;
    private LocalDate scheduleDate;
    private String timeSlot;
    private Integer totalQuota;
    private Integer availableQuota;
    private String status;
}
