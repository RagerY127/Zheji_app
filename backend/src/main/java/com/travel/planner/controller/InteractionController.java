package com.travel.planner.controller;

import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.service.InteractionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/interactions")
@PreAuthorize("isAuthenticated()")
public class InteractionController {
    
    @Autowired
    private InteractionService interactionService;
    
    @PostMapping("/journals/{journalId}/like")
    public ResponseEntity<ApiResponse<Void>> likeJournal(
            @PathVariable Long journalId,
            @RequestAttribute("userId") Long userId) {
        interactionService.likeJournal(journalId, userId);
        return ResponseEntity.ok(ApiResponse.success("点赞成功", null));
    }
    
    @DeleteMapping("/journals/{journalId}/like")
    public ResponseEntity<ApiResponse<Void>> unlikeJournal(
            @PathVariable Long journalId,
            @RequestAttribute("userId") Long userId) {
        interactionService.unlikeJournal(journalId, userId);
        return ResponseEntity.ok(ApiResponse.success("取消点赞成功", null));
    }
    
    @PostMapping("/journals/{journalId}/collect")
    public ResponseEntity<ApiResponse<Void>> collectJournal(
            @PathVariable Long journalId,
            @RequestAttribute("userId") Long userId) {
        interactionService.collectJournal(journalId, userId);
        return ResponseEntity.ok(ApiResponse.success("收藏成功", null));
    }
    
    @DeleteMapping("/journals/{journalId}/collect")
    public ResponseEntity<ApiResponse<Void>> uncollectJournal(
            @PathVariable Long journalId,
            @RequestAttribute("userId") Long userId) {
        interactionService.uncollectJournal(journalId, userId);
        return ResponseEntity.ok(ApiResponse.success("取消收藏成功", null));
    }
    
    @GetMapping("/journals/{journalId}/status")
    public ResponseEntity<ApiResponse<Map<String, Boolean>>> getInteractionStatus(
            @PathVariable Long journalId,
            @RequestAttribute("userId") Long userId) {
        boolean hasLiked = interactionService.hasLiked(journalId, userId);
        boolean hasCollected = interactionService.hasCollected(journalId, userId);
        
        Map<String, Boolean> data = new HashMap<>();
        data.put("hasLiked", hasLiked);
        data.put("hasCollected", hasCollected);
        return ResponseEntity.ok(ApiResponse.success(data));
    }
}
