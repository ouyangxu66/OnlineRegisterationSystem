package com.onlinereg.controller;

import com.onlinereg.dto.ApiResponse;
import com.onlinereg.dto.AppointmentRequest;
import com.onlinereg.dto.AppointmentVO;
import com.onlinereg.service.AppointmentService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/appointments")
public class AppointmentController {

    private final AppointmentService appointmentService;

    public AppointmentController(AppointmentService appointmentService) {
        this.appointmentService = appointmentService;
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    public ApiResponse<AppointmentVO> create(HttpServletRequest request,
                                              @Valid @RequestBody AppointmentRequest appointmentRequest) {
        Long userId = (Long) request.getAttribute("userId");
        if (userId == null) return ApiResponse.unauthorized("未登录");
        return ApiResponse.success("预约成功", appointmentService.createAppointment(userId, appointmentRequest));
    }

    @GetMapping
    public ApiResponse<List<AppointmentVO>> list(HttpServletRequest request) {
        Long userId = (Long) request.getAttribute("userId");
        if (userId == null) return ApiResponse.unauthorized("未登录");
        return ApiResponse.success(appointmentService.listByUser(userId));
    }

    @PutMapping("/{id}/cancel")
    public ApiResponse<Void> cancel(HttpServletRequest request, @PathVariable Long id) {
        Long userId = (Long) request.getAttribute("userId");
        if (userId == null) return ApiResponse.unauthorized("未登录");
        appointmentService.cancelAppointment(userId, id);
        return ApiResponse.success("取消成功", null);
    }
}
