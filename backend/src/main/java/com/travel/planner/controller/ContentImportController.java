package com.travel.planner.controller;

import com.travel.planner.dto.request.ContentImportRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.ContentImportResponse;
import com.travel.planner.service.ContentImportService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/content-import")
public class ContentImportController {

    @Autowired
    private ContentImportService contentImportService;

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<ContentImportResponse>> importContent(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody ContentImportRequest request) {
        ContentImportResponse response = contentImportService.importContent(userId, request.getInput());
        return ResponseEntity.ok(ApiResponse.success("导入成功", response));
    }
}
