package com.javaweb.converter;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.entity.RentAreaEntity;
import com.javaweb.model.dto.BuildingDTO;
import org.modelmapper.ModelMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Component
public class BuildingConverter {

    @Autowired
    private ModelMapper modelMapper;

    public BuildingDTO convertToDto(BuildingEntity entity){
        BuildingDTO buildingDTO =  modelMapper.map(entity, BuildingDTO.class);
        List<RentAreaEntity> rentAreaEntities = entity.getRentAreaEntities();
        String rentArea = "";
        if (rentAreaEntities != null && !rentAreaEntities.isEmpty()) {
            rentArea = rentAreaEntities.stream()
                    .filter(it -> it.getValue() != null)
                    .map(it -> it.getValue().toString())
                    .collect(Collectors.joining(", "));
        }
        buildingDTO.setRentArea(rentArea);

        if (entity.getTypeCode() != null && !entity.getTypeCode().isEmpty()) {
            List<String> typeCodeList = Arrays.stream(entity.getTypeCode().split(","))
                    .map(String::trim)
                    .filter(s -> !s.isEmpty())
                    .collect(Collectors.toList());
            buildingDTO.setTypeCode(typeCodeList);
        } else {
            buildingDTO.setTypeCode(new ArrayList<>()); // hoặc Collections.emptyList() tùy bạn muốn null-safe hay không
        }

        return buildingDTO;
    }
    public BuildingEntity convertToEntity(BuildingDTO dto) {
        BuildingEntity buildingEntity = modelMapper.map(dto, BuildingEntity.class);

        // 1. Xử lý typeCode: List<String> -> String
        if (dto.getTypeCode() != null) {
            String typeCode = String.join(", ", dto.getTypeCode());
            buildingEntity.setTypeCode(typeCode);
        }

//         2. Xử lý rentArea: String "200, 300" -> List<RentAreaEntity>
        List<RentAreaEntity> rentAreaEntities = null;
        if (dto.getRentArea() != null && !dto.getRentArea().isEmpty()) {
            rentAreaEntities = Arrays.stream(dto.getRentArea().split(","))
                    .map(String::trim)
                    .filter(s -> !s.isEmpty())
                    .map(areaStr -> {
                        RentAreaEntity rentAreaEntity = new RentAreaEntity();
                        rentAreaEntity.setValue(Integer.parseInt(areaStr));
                        rentAreaEntity.setBuilding(buildingEntity);
                        return rentAreaEntity;
                    })
                    .collect(Collectors.toList());

            buildingEntity.setRentAreaEntities(rentAreaEntities);
        }

        return buildingEntity;
    }
}
