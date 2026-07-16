package com.javaweb.service.impl;

import com.javaweb.converter.BuildingConverter;
import com.javaweb.converter.BuildingSearchResponseConverter;
import com.javaweb.entity.AssignmentBuilding;
import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.UserEntity;
import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.model.response.StaffResponseDTO;
import com.javaweb.repository.AssignmentBuildingRepository;
import com.javaweb.repository.BuildingRepository;
import com.javaweb.repository.RentAreaRepository;
import com.javaweb.repository.UserRepository;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.userdetails.User;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;


import javax.persistence.criteria.CriteriaBuilder;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@Transactional
public class BuildingServiceImpl implements BuildingService {

    @Autowired
    private BuildingRepository buildingRepository;
    @Autowired
    private BuildingSearchResponseConverter buildingSearchResponseConverter;

    @Autowired
    private BuildingConverter buildingConverter;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private AssignmentBuildingRepository assignmentBuildingRepository;

    @Autowired
    private RentAreaRepository rentAreaRepository;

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
    public BuildingDTO createOrUpdateBuilding(BuildingDTO buildingDTO) {
        BuildingEntity buildingEntity = buildingConverter.convertToEntity(buildingDTO);
        if(buildingEntity.getId() != null){
            rentAreaRepository.deleteByBuildingId(buildingEntity.getId());
        }
        BuildingEntity entity =  buildingRepository.save(buildingEntity);
        if(entity.getRentAreaEntities() != null && !entity.getRentAreaEntities().isEmpty()){
            rentAreaRepository.saveAll(buildingEntity.getRentAreaEntities());
        }
        return buildingConverter.convertToDto(entity);
    }

    @Override
    public BuildingDTO findById(Integer id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id).get();
        return buildingConverter.convertToDto(buildingEntity);
    }

    @Override
    public void deleteByIdIn(List<Integer> ids) {
        rentAreaRepository.deleteByBuildingIdIn(ids);
        assignmentBuildingRepository.deleteByBuildingIdIn(ids);
        buildingRepository.deleteByIdIn(ids);
    }

    @Override
    public ResponseDTO getStaffs(Integer id) {
        BuildingEntity buildingEntity = buildingRepository.findById(id).get();
//        List<AssignmentBuilding> assignmentBuildings = buildingEntity.getAssignmentBuildings();
        List<AssignmentBuilding> assignmentBuildings = assignmentBuildingRepository.findByBuildingId(id);
        List<UserEntity> assignStaffs = new ArrayList<>();

        for(AssignmentBuilding assignmentBuilding: assignmentBuildings){
            UserEntity entity = assignmentBuilding.getStaff();
            assignStaffs.add(entity);
        }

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

    @Override
    @Transactional
    public void assignmentBuilding(AssignmentBuildingDTO assignmentBuildingDTO) {
        BuildingEntity buildingEntity = buildingRepository.findById(assignmentBuildingDTO.getBuildingId()).get();
        List<UserEntity> userEntities = userRepository.findByIdIn(assignmentBuildingDTO.getStaffs());

        assignmentBuildingRepository.deleteByBuildingId(assignmentBuildingDTO.getBuildingId());

        List<AssignmentBuilding> assignmentBuildings =  userEntities.stream().map(
                it -> {
                    AssignmentBuilding assignmentBuilding = new AssignmentBuilding();
                    assignmentBuilding.setBuilding(buildingEntity);
                    assignmentBuilding.setStaff(it);
                    return assignmentBuilding;
                }
        ).collect(Collectors.toList());
        assignmentBuildingRepository.saveAll(assignmentBuildings);
    }
}
