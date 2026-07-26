package com.travel.planner.controller;

import com.travel.planner.dto.request.JournalCreateRequest;
import com.travel.planner.dto.request.JournalUpdateRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.TravelJournalDTO;
import com.travel.planner.service.JournalService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/journals")
public class JournalController {
    
    @Autowired
    private JournalService journalService;
    
    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<TravelJournalDTO>> createJournal(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody JournalCreateRequest request) {
        TravelJournalDTO journal = journalService.createJournal(userId, request);
        return ResponseEntity.ok(ApiResponse.success("创建成功", journal));
    }
    
    @GetMapping
    public ResponseEntity<ApiResponse<Page<TravelJournalDTO>>> getPublicJournals(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<TravelJournalDTO> journals = journalService.getPublicJournals(pageable);
        return ResponseEntity.ok(ApiResponse.success(journals));
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<TravelJournalDTO>> getJournalById(@PathVariable Long id) {
        TravelJournalDTO journal = journalService.getJournalById(id);
        return ResponseEntity.ok(ApiResponse.success(journal));
    }
    
    @GetMapping("/user/{userId}")
    public ResponseEntity<ApiResponse<Page<TravelJournalDTO>>> getUserJournals(
            @PathVariable Long userId,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "10") int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("createdAt").descending());
        Page<TravelJournalDTO> journals = journalService.getUserJournals(userId, pageable);
        return ResponseEntity.ok(ApiResponse.success(journals));
    }
    
    @PutMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<TravelJournalDTO>> updateJournal(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId,
            @RequestBody JournalUpdateRequest request) {
        TravelJournalDTO journal = journalService.updateJournal(id, userId, request);
        return ResponseEntity.ok(ApiResponse.success("更新成功", journal));
    }
    
    @DeleteMapping("/{id}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Void>> deleteJournal(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        journalService.deleteJournal(id, userId);
        return ResponseEntity.ok(ApiResponse.success("删除成功", null));
    }
    
    @PostMapping("/{id}/publish")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<TravelJournalDTO>> publishJournal(
            @PathVariable Long id,
            @RequestAttribute("userId") Long userId) {
        TravelJournalDTO journal = journalService.publishJournal(id, userId);
        return ResponseEntity.ok(ApiResponse.success("发布成功", journal));
    }
}
