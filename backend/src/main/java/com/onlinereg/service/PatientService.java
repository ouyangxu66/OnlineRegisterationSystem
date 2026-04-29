package com.onlinereg.service;

import com.onlinereg.dto.PatientRequest;
import com.onlinereg.dto.PatientVO;
import com.onlinereg.entity.Patient;
import com.onlinereg.exception.BusinessException;
import com.onlinereg.repository.PatientRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class PatientService {

    private final PatientRepository patientRepository;

    public PatientService(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }

    public List<PatientVO> listByUserId(Long userId) {
        return patientRepository.findByUserId(userId).stream()
                .map(this::toVO)
                .collect(Collectors.toList());
    }

    public PatientVO add(Long userId, PatientRequest request) {
        Patient patient = new Patient();
        patient.setUserId(userId);
        patient.setName(request.getName());
        patient.setIdCard(request.getIdCard());
        patient.setPhone(request.getPhone());
        patientRepository.save(patient);
        return toVO(patient);
    }

    public Patient getPatientEntity(Long patientId) {
        return patientRepository.findById(patientId)
                .orElseThrow(() -> new BusinessException("就诊人不存在"));
    }

    public void verifyPatientOwnership(Long patientId, Long userId) {
        Patient patient = patientRepository.findById(patientId)
                .orElseThrow(() -> new BusinessException("就诊人不存在"));
        if (!patient.getUserId().equals(userId)) {
            throw new BusinessException("无权操作此就诊人");
        }
    }

    private PatientVO toVO(Patient patient) {
        PatientVO vo = new PatientVO();
        vo.setId(patient.getId());
        vo.setName(patient.getName());
        vo.setIdCard(patient.getIdCard());
        vo.setPhone(patient.getPhone());
        vo.setCreatedAt(patient.getCreatedAt());
        return vo;
    }
}
