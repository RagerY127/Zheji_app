package com.travel.planner.controller;

import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.FollowDTO;
import com.travel.planner.service.FollowService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/follows")
@PreAuthorize("isAuthenticated()")
public class FollowController {
    
    @Autowired
    private FollowService followService;
    
    @PostMapping("/{followingId}")
    public ResponseEntity<ApiResponse<Void>> followUser(
            @RequestAttribute("userId") Long userId,
            @PathVariable Long followingId) {
        followService.followUser(userId, followingId);
        return ResponseEntity.ok(ApiResponse.success("关注成功", null));
    }
    
    @DeleteMapping("/{followingId}")
    public ResponseEntity<ApiResponse<Void>> unfollowUser(
            @RequestAttribute("userId") Long userId,
            @PathVariable Long followingId) {
        followService.unfollowUser(userId, followingId);
        return ResponseEntity.ok(ApiResponse.success("取消关注成功", null));
    }
    
    @GetMapping("/following")
    public ResponseEntity<ApiResponse<List<FollowDTO>>> getFollowingList(
            @RequestAttribute("userId") Long userId) {
        List<FollowDTO> list = followService.getFollowingList(userId);
        return ResponseEntity.ok(ApiResponse.success(list));
    }
    
    @GetMapping("/followers")
    public ResponseEntity<ApiResponse<List<FollowDTO>>> getFollowerList(
            @RequestAttribute("userId") Long userId) {
        List<FollowDTO> list = followService.getFollowerList(userId);
        return ResponseEntity.ok(ApiResponse.success(list));
    }
    
    @GetMapping("/check/{targetUserId}")
    public ResponseEntity<ApiResponse<Map<String, Boolean>>> checkFollow(
            @RequestAttribute("userId") Long userId,
            @PathVariable Long targetUserId) {
        boolean isFollowing = followService.isFollowing(userId, targetUserId);
        Map<String, Boolean> data = new HashMap<>();
        data.put("isFollowing", isFollowing);
        return ResponseEntity.ok(ApiResponse.success(data));
    }
    
    @GetMapping("/count/{userId}")
    public ResponseEntity<ApiResponse<Map<String, Long>>> getFollowCount(@PathVariable Long userId) {
        long followingCount = followService.getFollowingCount(userId);
        long followerCount = followService.getFollowerCount(userId);
        
        Map<String, Long> data = new HashMap<>();
        data.put("followingCount", followingCount);
        data.put("followerCount", followerCount);
        return ResponseEntity.ok(ApiResponse.success(data));
    }
}
