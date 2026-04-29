package com.onlinereg.controller;

import com.onlinereg.dto.ApiResponse;
import com.onlinereg.dto.DepartmentVO;
import com.onlinereg.dto.DoctorVO;
import com.onlinereg.dto.ScheduleVO;
import com.onlinereg.service.DepartmentService;
import com.onlinereg.service.DoctorService;
import com.onlinereg.service.ScheduleService;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api")
public class HospitalController {

    private final DepartmentService departmentService;
    private final DoctorService doctorService;
    private final ScheduleService scheduleService;

    public HospitalController(DepartmentService departmentService,
                              DoctorService doctorService,
                              ScheduleService scheduleService) {
        this.departmentService = departmentService;
        this.doctorService = doctorService;
        this.scheduleService = scheduleService;
    }

    @GetMapping("/departments")
    public ApiResponse<List<DepartmentVO>> listDepartments() {
        return ApiResponse.success(departmentService.listAll());
    }

    @GetMapping("/departments/{id}/doctors")
    public ApiResponse<List<DoctorVO>> listDoctors(@PathVariable Long id) {
        return ApiResponse.success(doctorService.listByDepartmentId(id));
    }

    @GetMapping("/doctors/{id}/schedules")
    public ApiResponse<List<ScheduleVO>> listSchedules(@PathVariable Long id) {
        return ApiResponse.success(scheduleService.listByDoctor(id));
    }
}
