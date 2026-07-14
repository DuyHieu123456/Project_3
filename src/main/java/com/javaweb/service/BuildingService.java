package com.javaweb.service;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.model.response.ResponseDTO;

import java.util.List;

public interface BuildingService {
    List<BuildingSearchResponse> findAll(BuildingSearchRequest buildingSearchRequest);
    void createBuilding(BuildingDTO buildingDTO);
    BuildingDTO findById(Integer id);
    void deleteByIdIn(List<Integer> ids);
    ResponseDTO getStaffs(Integer id);
}
