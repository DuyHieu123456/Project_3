package com.javaweb.service.impl;

import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchResponseConverter;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.User;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


import javax.persistence.criteria.CriteriaBuilder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;

@Service
public class BuildingServiceImpl implements BuildingService {

    @Autowired
    private BuildingRepository buildingRepository;
    @Autowired
    private BuildingSearchResponseConverter buildingSearchResponseConverter;

    @Autowired
    private BuildingConverter buildingConverter;

    @Autowired
    private UserRepository userRepository;

    @Override
    public List<BuildingSearchResponse> findAll(BuildingSearchRequest buildingSearchRequest) {
        List<BuildingEntity> buildingEntities = buildingRepository.findAll(buildingSearchRequest);
        List<BuildingSearchResponse> buildingSearchResponses = new ArrayList<>();
        for(BuildingEntity buildingEntity : buildingEntities){
            BuildingSearchResponse response = buildingSearchResponseConverter.toBuildingSearchResponse(buildingEntity);
            buildingSearchResponses.add(response);
        }
        return buildingSearchResponses;
    }

    @Override
    public void createBuilding(BuildingDTO buildingDTO) {
        BuildingEntity buildingEntity = buildingConverter.convertToEntity(buildingDTO);
        buildingRepository.save(buildingEntity);
    }

    @Override
    public BuildingDTO findById(Integer id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id).get();
        return buildingConverter.convertToDto(buildingEntity);
    }

    @Transactional
    @Override
    public void deleteByIdIn(List<Integer> ids) {
        buildingRepository.deleteByIdIn(ids);
    }

    @Override
    public ResponseDTO getStaffs(Integer id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id).get();
        List<UserEntity> assignStaffs = buildingEntity.getUsers();
        List<UserEntity> users = userRepository.findByStatusAndRoles_Code(1, "Staff");
        List<StaffResponseDTO> staffResponseDTOS = new ArrayList<>();
        ResponseDTO responseDTO = new ResponseDTO();


        for(UserEntity user: users){
            StaffResponseDTO staffResponseDTO = new StaffResponseDTO();
            staffResponseDTO.setStaffId(user.getId());
            staffResponseDTO.setFullName(user.getFullName());
            if(assignStaffs.contains(user)){
                staffResponseDTO.setChecked("checked");
            }
            else{
                staffResponseDTO.setChecked("");
            }
            staffResponseDTOS.add(staffResponseDTO);
        }


        responseDTO.setData(staffResponseDTOS);
        responseDTO.setMessage("Success");
        responseDTO.setDetail("Get staffs successfully");
        return responseDTO;
    }
}
