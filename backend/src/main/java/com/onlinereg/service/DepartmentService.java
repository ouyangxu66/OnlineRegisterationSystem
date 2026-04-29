package com.onlinereg.service;

import com.onlinereg.dto.DepartmentVO;
import com.onlinereg.entity.Department;
import com.onlinereg.repository.DepartmentRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class DepartmentService {

    private final DepartmentRepository departmentRepository;

    public DepartmentService(DepartmentRepository departmentRepository) {
        this.departmentRepository = departmentRepository;
    }

    public List<DepartmentVO> listAll() {
        return departmentRepository.findAll().stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    public Department getById(Long id) {
        return departmentRepository.findById(id).orElse(null);
    }

    private DepartmentVO toVO(Department dept) {
        DepartmentVO vo = new DepartmentVO();
        vo.setId(dept.getId());
        vo.setName(dept.getName());
        vo.setDescription(dept.getDescription());
        return vo;
    }
}
