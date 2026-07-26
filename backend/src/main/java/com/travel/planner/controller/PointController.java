package com.travel.planner.controller;

import com.travel.planner.dto.request.PointExchangeRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.PointTransactionDTO;
import com.travel.planner.service.PointService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/points")
@PreAuthorize("isAuthenticated()")
public class PointController {
    
    @Autowired
    private PointService pointService;
    
    @GetMapping
    public ResponseEntity<ApiResponse<Map<String, Integer>>> getUserPoints(
            @RequestAttribute("userId") Long userId) {
        Integer points = pointService.getUserPoints(userId);
        Map<String, Integer> data = new HashMap<>();
        data.put("points", points);
        return ResponseEntity.ok(ApiResponse.success(data));
    }
    
    @GetMapping("/transactions")
    public ResponseEntity<ApiResponse<Page<PointTransactionDTO>>> getTransactions(
            @RequestAttribute("userId") Long userId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<PointTransactionDTO> transactions = pointService.getTransactionHistory(userId, pageable);
        return ResponseEntity.ok(ApiResponse.success(transactions));
    }
    
    @PostMapping("/exchange")
    public ResponseEntity<ApiResponse<Void>> exchangePoints(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody PointExchangeRequest request) {
        pointService.exchangePoints(userId, request.getCost(), request.getItem());
        return ResponseEntity.ok(ApiResponse.success("兑换成功", null));
    }
    
    @PostMapping("/checkin")
    public ResponseEntity<ApiResponse<Void>> dailyCheckin(
            @RequestAttribute("userId") Long userId) {
        pointService.dailyCheckin(userId);
        return ResponseEntity.ok(ApiResponse.success("签到成功", null));
    }
}
