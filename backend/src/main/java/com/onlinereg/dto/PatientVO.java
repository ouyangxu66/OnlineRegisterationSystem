package com.onlinereg.dto;

import lombok.Data;
import java.time.LocalDateTime;

@Data
public class PatientVO {
    private Long id;
    private String name;
    private String idCard;
    private String phone;
    private LocalDateTime createdAt;
}
