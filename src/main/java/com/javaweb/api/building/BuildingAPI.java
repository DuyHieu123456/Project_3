package com.javaweb.api.building;


import com.javaweb.model.dto.AssignmentBuildingDTO;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.response.ResponseDTO;
import com.javaweb.service.BuildingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/building")
public class BuildingAPI {
    @Autowired
    private BuildingService buildingService;

    @PostMapping
    public void createOrUpdateBuilding(@RequestBody BuildingDTO buildingDTO) {
        buildingService.createBuilding(buildingDTO);
        System.out.println("oke");
    }

    @DeleteMapping("/{ids}")
    public void buildingDelete(@PathVariable List<Integer> ids){
        //       xử lý db
        buildingService.deleteByIdIn(ids);
    }
    @GetMapping("/{id}/staffs")
    public ResponseDTO getStaffs(@PathVariable Integer id){
        ResponseDTO result =  buildingService.getStaffs(id);
        return result;
    }

    @PostMapping("assignment")
    public void assignmentBuilding(@RequestBody AssignmentBuildingDTO assignmentBuildingDTO){
        System.out.println("oke");
    }
}
