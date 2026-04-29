package com.onlinereg.dto;

import lombok.Data;
import java.time.LocalDate;
import java.time.LocalDateTime;

@Data
public class AppointmentVO {
    private Long id;
    private String appointmentNo;
    private String patientName;
    private String patientIdCard;
    private String doctorName;
    private String doctorTitle;
    private String departmentName;
    private LocalDate appointmentDate;
    private String timeSlot;
    private String status;
    private LocalDateTime createdAt;
    private LocalDateTime cancelTime;
}
