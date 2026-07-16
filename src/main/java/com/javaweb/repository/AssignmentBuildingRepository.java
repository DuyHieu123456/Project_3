package com.javaweb.repository;

import com.javaweb.entity.AssignmentBuilding;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface AssignmentBuildingRepository extends JpaRepository<AssignmentBuilding, Integer> {
    List<AssignmentBuilding> findByBuildingId(Integer buildingId);
    void deleteByBuildingId(Integer buildingId);
    void deleteByBuildingIdIn(List<Integer> buildingId);
}
