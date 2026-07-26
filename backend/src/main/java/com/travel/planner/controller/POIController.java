package com.travel.planner.controller;

import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.POIDTO;
import com.travel.planner.service.POIService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/poi")
public class POIController {
    
    @Autowired
    private POIService poiService;
    
    @PostMapping("/route/{routeId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<POIDTO>> createPOI(
            @PathVariable Long routeId,
            @RequestBody POIDTO dto) {
        POIDTO created = poiService.createPOI(routeId, dto);
        return ResponseEntity.ok(ApiResponse.success("创建成功", created));
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<POIDTO>> getPOIById(@PathVariable Long id) {
        POIDTO poi = poiService.getPOIById(id);
        return ResponseEntity.ok(ApiResponse.success(poi));
    }
    
    @GetMapping("/route/{routeId}")
    public ResponseEntity<ApiResponse<List<POIDTO>>> getPOIsByRouteId(@PathVariable Long routeId) {
        List<POIDTO> pois = poiService.getPOIsByRouteId(routeId);
        return ResponseEntity.ok(ApiResponse.success(pois));
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<POIDTO>> updatePOI(
            @PathVariable Long id,
            @RequestBody POIDTO dto) {
        POIDTO updated = poiService.updatePOI(id, dto);
        return ResponseEntity.ok(ApiResponse.success("更新成功", updated));
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Void>> deletePOI(@PathVariable Long id) {
        poiService.deletePOI(id);
        return ResponseEntity.ok(ApiResponse.success("删除成功", null));
    }
}
