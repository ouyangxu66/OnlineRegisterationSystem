package com.onlinereg.dto;

import lombok.Data;

@Data
public class DoctorVO {
    private Long id;
    private String name;
    private String title;
    private String specialty;
    private String introduction;
}
