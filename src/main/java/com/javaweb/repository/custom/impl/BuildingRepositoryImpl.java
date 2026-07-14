package com.javaweb.repository.custom.impl;

import com.javaweb.entity.BuildingEntity;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.repository.custom.BuildingRepositoryCustom;
import com.javaweb.utils.StringUtils;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;
import javax.persistence.Query;
import javax.transaction.Transactional;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;


@Transactional
@Repository
public class BuildingRepositoryImpl implements BuildingRepositoryCustom {

    @PersistenceContext
    EntityManager entityManager;


    @Override
    public List<BuildingEntity> findAll(BuildingSearchRequest buildingSearchRequest) {
        List<BuildingEntity> buildings = new ArrayList<BuildingEntity>();
        StringBuilder sql = new StringBuilder("SELECT * from building b");
        StringBuilder where = new StringBuilder(" WHERE 1 = 1");
        joinTable(buildingSearchRequest, sql);

        queryNomal(buildingSearchRequest, where);
        querySpecial(buildingSearchRequest, where);
        sql.append(where);
        sql.append(" group by b.id");
        Query query = entityManager.createNativeQuery(sql.toString(), BuildingEntity.class);
        return query.getResultList();
    }

    private void joinTable(BuildingSearchRequest buildingSearchRequest, StringBuilder sql) {
        Long staffId = buildingSearchRequest.getStaffId();
        if(staffId != null) {
            sql.append(" JOIN assignmentbuilding on assignmentbuilding.buildingid = b.id");
        }
        Long areaFrom = buildingSearchRequest.getAreaFrom();
        Long areaTo =  buildingSearchRequest.getAreaTo();
        if(areaFrom != null || areaTo != null) {
            sql.append(" JOIN rentarea on rentarea.buildingid = b.id");
        }
    }
    private void queryNomal(BuildingSearchRequest buildingSearchRequest, StringBuilder where) {
        try {
            Field[] fields = BuildingSearchRequest.class.getDeclaredFields();
            for(Field item : fields) {
                item.setAccessible(true);
                String key = item.getName();
                if(!key.equals("staffId") && !key.startsWith("area")
                        && !key.equals("typeCode") && !key.startsWith("rentPrice")) {
                    Object value = item.get(buildingSearchRequest);
                    if(value != null && StringUtils.check(value.toString())) {
                        key = key.toLowerCase();
                        if(item.getType().getName().equals("java.lang.Long") || item.getType().getName().equals("java.lang.Integer")) {
                            where.append(" AND b." + key + " = " + value);
                        }
                        else if(item.getType().getName().equals("java.lang.String")) {
                            where.append(" AND b." + key + " LIKE '%" + value +"%' ");
                        }
                    }
                }
            }

        }
        catch(Exception e) {
            e.printStackTrace();
        }

    }

    private void querySpecial(BuildingSearchRequest buildingSearchRequest, StringBuilder where) {
        Long staffId = buildingSearchRequest.getStaffId();
        if(staffId != null) {
            where.append(" AND assignmentbuilding.staffid = " + staffId);
        }
        Long areaFrom = buildingSearchRequest.getAreaFrom();
        Long areaTo =  buildingSearchRequest.getAreaTo();
        if(areaFrom != null) {
            where.append(" AND rentarea.value >= " + areaFrom);
        }
        if(areaTo != null) {
            where.append(" AND rentarea.value <= " + areaTo);
        }

        Long rentPriceFrom = buildingSearchRequest.getRentPriceFrom();
        Long rentPriceTo =  buildingSearchRequest.getRentPriceTo();
        if(rentPriceFrom != null) {
            where.append(" AND b.rentprice >= " + rentPriceFrom);
        }
        if(rentPriceTo != null) {
            where.append(" AND b.rentprice <= " + rentPriceTo);
        }

        List<String> typeCode = buildingSearchRequest.getTypeCode();
        if(typeCode != null && typeCode.size() != 0) {
            String code = typeCode.stream().map(it -> "'" + it + "'").collect(Collectors.joining(", "));

            where.append(" AND b.type IN ( " + code + ")");
        }

    }
}
