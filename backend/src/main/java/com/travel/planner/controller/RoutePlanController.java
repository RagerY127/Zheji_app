package com.travel.planner.controller;

import com.travel.planner.dto.request.RoutePlanRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.service.GaodeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@RestController
@RequestMapping("/api/route")
public class RoutePlanController {

    @Autowired
    private GaodeService gaodeService;

    /**
     * 根据坐标列表计算路线
     * @param request 包含坐标列表和交通方式
     * @return 各段路线的距离、时间、polyline
     */
    @PostMapping("/plan")
    public ResponseEntity<ApiResponse<Map<String, Object>>> planRoute(@RequestBody RoutePlanRequest request) {
        try {
            List<RoutePlanRequest.Coordinate> coordinates = request.getCoordinates();
            if (coordinates == null || coordinates.size() < 2) {
                return ResponseEntity.ok(ApiResponse.error("至少需要2个坐标点"));
            }

            String transportMode = request.getTransportMode();
            if (transportMode == null || transportMode.isEmpty()) {
                transportMode = "driving";
            }

            Map<String, Object> result = gaodeService.calculateRouteByCoordinates(coordinates, transportMode);
            return ResponseEntity.ok(ApiResponse.success(result));
        } catch (Exception e) {
            return ResponseEntity.ok(ApiResponse.error(e.getMessage()));
        }
    }
}
