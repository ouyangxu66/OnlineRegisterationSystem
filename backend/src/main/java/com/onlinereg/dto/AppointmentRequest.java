package com.onlinereg.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class AppointmentRequest {
    @NotNull(message = "请选择就诊人")
    private Long patientId;

    @NotNull(message = "请选择排班")
    private Long scheduleId;
}
