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

import java.util.Map;

@RestController
@RequestMapping("/api/points")
public class PointController {

    @Autowired
    private PointService pointService;

    @GetMapping("/balance")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Map<String, Object>>> getBalance(
            @RequestAttribute("userId") Long userId) {
        int points = pointService.getUserPoints(userId);
        return ResponseEntity.ok(ApiResponse.success(Map.of("points", points)));
    }

    @GetMapping("/history")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Page<PointTransactionDTO>>> getHistory(
            @RequestAttribute("userId") Long userId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<PointTransactionDTO> history = pointService.getTransactionHistory(userId, pageable);
        return ResponseEntity.ok(ApiResponse.success(history));
    }

    @PostMapping("/exchange")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<PointTransactionDTO>> exchangePoints(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody PointExchangeRequest request) {
        PointTransactionDTO transaction = pointService.exchangePoints(userId, request);
        return ResponseEntity.ok(ApiResponse.success("兑换成功", transaction));
    }
}
