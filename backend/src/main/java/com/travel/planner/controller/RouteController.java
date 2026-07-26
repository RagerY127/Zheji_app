package com.travel.planner.controller;

import com.travel.planner.dto.request.RoutePlanRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.RoutePlanDTO;
import com.travel.planner.service.RoutePlanningService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/routes")
public class RouteController {
    
    @Autowired
    private RoutePlanningService routePlanningService;
    
    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> createRoute(
            @RequestBody RoutePlanDTO dto,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO created = routePlanningService.createRoute(userId, dto);
        return ResponseEntity.ok(ApiResponse.success("创建成功", created));
    }
    
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<List<RoutePlanDTO>>> getUserRoutes(
            @RequestAttribute("userId") Long userId) {
        List<RoutePlanDTO> routes = routePlanningService.getUserRoutes(userId);
        return ResponseEntity.ok(ApiResponse.success(routes));
    }
    
    @GetMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> getRouteById(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO route = routePlanningService.getRouteById(id, userId);
        return ResponseEntity.ok(ApiResponse.success(route));
    }
    
    @GetMapping("/status/{status}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<List<RoutePlanDTO>>> getRoutesByStatus(
            @PathVariable String status,
            @RequestAttribute("userId") Long userId) {
        List<RoutePlanDTO> routes = routePlanningService.getRoutesByStatus(userId, status);
        return ResponseEntity.ok(ApiResponse.success(routes));
    }
    
    @GetMapping("/home")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Map<String, List<RoutePlanDTO>>>> getHomeRoutes(
            @RequestAttribute("userId") Long userId) {
        Map<String, List<RoutePlanDTO>> routes = routePlanningService.getHomeRoutes(userId);
        return ResponseEntity.ok(ApiResponse.success(routes));
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> updateRoute(
            @PathVariable Long id,
            @RequestBody RoutePlanDTO dto,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO updated = routePlanningService.updateRoute(id, userId, dto);
        return ResponseEntity.ok(ApiResponse.success("更新成功", updated));
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Void>> deleteRoute(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        routePlanningService.deleteRoute(id, userId);
        return ResponseEntity.ok(ApiResponse.success("删除成功", null));
    }
    
    @PostMapping("/{id}/confirm")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> confirmRoute(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO confirmed = routePlanningService.confirmRoute(id, userId);
        return ResponseEntity.ok(ApiResponse.success("路线已确认", confirmed));
    }
    
    @PostMapping("/{id}/start")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> startRoute(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO started = routePlanningService.startRoute(id, userId);
        return ResponseEntity.ok(ApiResponse.success("行程已开始", started));
    }
    
    @PostMapping("/{id}/finish")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> finishRoute(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO finished = routePlanningService.finishRoute(id, userId);
        return ResponseEntity.ok(ApiResponse.success("行程已结束，游记草稿已创建", finished));
    }
    
    @PostMapping("/plan")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<RoutePlanDTO>> planRoute(
            @Valid @RequestBody RoutePlanRequest request,
            @RequestAttribute("userId") Long userId) {
        RoutePlanDTO planned = routePlanningService.planRoute(userId, request);
        return ResponseEntity.ok(ApiResponse.success("路线规划成功", planned));
    }
}
