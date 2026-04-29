package com.onlinereg.service;

import com.onlinereg.dto.DoctorVO;
import com.onlinereg.entity.Doctor;
import com.onlinereg.exception.BusinessException;
import com.onlinereg.repository.DoctorRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class DoctorService {

    private final DoctorRepository doctorRepository;

    public DoctorService(DoctorRepository doctorRepository) {
        this.doctorRepository = doctorRepository;
    }

    public List<DoctorVO> listByDepartmentId(Long departmentId) {
        return doctorRepository.findByDepartmentId(departmentId).stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    public Doctor getById(Long id) {
        return doctorRepository.findById(id)
                .orElseThrow(() -> new BusinessException("医生不存在"));
    }

    private DoctorVO toVO(Doctor doctor) {
        DoctorVO vo = new DoctorVO();
        vo.setId(doctor.getId());
        vo.setName(doctor.getName());
        vo.setTitle(doctor.getTitle());
        vo.setSpecialty(doctor.getSpecialty());
        vo.setIntroduction(doctor.getIntroduction());
        return vo;
    }
}
