package com.onlinereg.controller;

import com.onlinereg.dto.*;
import com.onlinereg.service.PatientService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/patients")
public class PatientController {

    private final PatientService patientService;

    public PatientController(PatientService patientService) {
        this.patientService = patientService;
    }

    @GetMapping
    public ApiResponse<List<PatientVO>> list(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        if (userId == null) return ApiResponse.unauthorized("未登录");
        return ApiResponse.success(patientService.listByUserId(userId));
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<PatientVO> add(HttpServletRequest request,
                                       @Valid @RequestBody PatientRequest patientRequest) {
        Long userId = (Long) request.getAttribute("userId");
        if (userId == null) return ApiResponse.unauthorized("未登录");
        return ApiResponse.success("添加成功", patientService.add(userId, patientRequest));
    }
}
