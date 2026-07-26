package com.travel.planner.controller;

import com.travel.planner.dto.request.BrowseRecordRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.BrowseHistoryDTO;
import com.travel.planner.service.BrowseHistoryService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/browse")
@PreAuthorize("isAuthenticated()")
public class BrowseController {
    
    @Autowired
    private BrowseHistoryService browseHistoryService;
    
    @PostMapping("/record")
    public ResponseEntity<ApiResponse<Void>> recordBrowse(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody BrowseRecordRequest request) {
        browseHistoryService.recordBrowse(userId, request.getTargetType(), request.getTargetId());
        return ResponseEntity.ok(ApiResponse.success("记录成功", null));
    }
    
    @GetMapping("/history")
    public ResponseEntity<ApiResponse<Page<BrowseHistoryDTO>>> getBrowseHistory(
            @RequestAttribute("userId") Long userId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        Pageable pageable = PageRequest.of(page, size);
        Page<BrowseHistoryDTO> history = browseHistoryService.getBrowseHistory(userId, pageable);
        return ResponseEntity.ok(ApiResponse.success(history));
    }
    
    @DeleteMapping("/history/{id}")
    public ResponseEntity<ApiResponse<Void>> deleteHistory(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        browseHistoryService.deleteHistory(id, userId);
        return ResponseEntity.ok(ApiResponse.success("删除成功", null));
    }
    
    @DeleteMapping("/history")
    public ResponseEntity<ApiResponse<Void>> clearHistory(
            @RequestAttribute("userId") Long userId) {
        browseHistoryService.clearHistory(userId);
        return ResponseEntity.ok(ApiResponse.success("清空成功", null));
    }
}
