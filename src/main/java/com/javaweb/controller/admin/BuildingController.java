package com.javaweb.controller.admin;



import com.javaweb.enums.BuildingType;
import com.javaweb.enums.DistrictCode;
import com.javaweb.model.dto.BuildingDTO;
import com.javaweb.model.request.BuildingSearchRequest;
import com.javaweb.model.response.BuildingSearchResponse;
import com.javaweb.service.BuildingService;
import com.javaweb.service.IUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.servlet.ModelAndView;

import java.util.List;

@Controller(value="buildingControllerOfAdmin")
public class BuildingController {

    @Autowired
    private IUserService userService;

    @Autowired
    private BuildingService buildingService;

    @RequestMapping(value = "/admin/building-list", method = RequestMethod.GET)
    public ModelAndView listBuilding(@ModelAttribute BuildingSearchRequest buildingSearchRequest) {
        ModelAndView mav = new ModelAndView("admin/building/list");
        mav.addObject("buildingSearchRequest", buildingSearchRequest);

        // xử lý
        List<BuildingSearchResponse> buildingList = buildingService.findAll(buildingSearchRequest);
        mav.addObject("buildingSearchResponse", buildingList);
        mav.addObject("listStaff", userService.listStaff());
        mav.addObject("district", DistrictCode.type());
        mav.addObject("typeCode", BuildingType.type());
        return mav;
    }
    @RequestMapping(value = "/admin/building-edit", method = RequestMethod.GET)
    public ModelAndView createBuilding(@ModelAttribute("buildingEdit") BuildingDTO buildingDTO) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        // xử lý
        mav.addObject("buildingEdit", buildingDTO);
        mav.addObject("district", DistrictCode.type());
        mav.addObject("typeCode", BuildingType.type());
        return mav;
    }
    @RequestMapping(value = "/admin/building-edit-{id}", method = RequestMethod.GET)
    public ModelAndView editBuilding(@PathVariable Integer id) {
        ModelAndView mav = new ModelAndView("admin/building/edit");

        // xử lý
        BuildingDTO dto = buildingService.findById(id);
        mav.addObject("buildingEdit", dto);
        mav.addObject("district", DistrictCode.type());
        mav.addObject("typeCode", BuildingType.type());
        return mav;
    }

}
