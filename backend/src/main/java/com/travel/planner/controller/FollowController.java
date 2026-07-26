package com.travel.planner.controller;

import com.travel.planner.dto.request.FollowRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.FollowDTO;
import com.travel.planner.service.FollowService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/follows")
public class FollowController {

    @Autowired
    private FollowService followService;

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<FollowDTO>> followUser(
            @RequestAttribute("userId") Long userId,
            @Valid @RequestBody FollowRequest request) {
        FollowDTO follow = followService.followUser(userId, request.getFollowingId());
        return ResponseEntity.ok(ApiResponse.success("关注成功", follow));
    }

    @DeleteMapping("/{followingId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Void>> unfollowUser(
            @RequestAttribute("userId") Long userId,
            @PathVariable Long followingId) {
        followService.unfollowUser(userId, followingId);
        return ResponseEntity.ok(ApiResponse.success("取消关注成功", null));
    }

    @GetMapping("/followers/{userId}")
    public ResponseEntity<ApiResponse<List<FollowDTO>>> getFollowers(@PathVariable Long userId) {
        List<FollowDTO> followers = followService.getFollowers(userId);
        return ResponseEntity.ok(ApiResponse.success(followers));
    }

    @GetMapping("/following/{userId}")
    public ResponseEntity<ApiResponse<List<FollowDTO>>> getFollowing(@PathVariable Long userId) {
        List<FollowDTO> following = followService.getFollowing(userId);
        return ResponseEntity.ok(ApiResponse.success(following));
    }

    @GetMapping("/check/{followingId}")
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<ApiResponse<Boolean>> isFollowing(
            @RequestAttribute("userId") Long userId,
            @PathVariable Long followingId) {
        boolean isFollowing = followService.isFollowing(userId, followingId);
        return ResponseEntity.ok(ApiResponse.success(isFollowing));
    }

    @GetMapping("/count/{userId}")
    public ResponseEntity<ApiResponse<FollowCountResponse>> getFollowCount(@PathVariable Long userId) {
        long followerCount = followService.getFollowerCount(userId);
        long followingCount = followService.getFollowingCount(userId);
        FollowCountResponse response = new FollowCountResponse(followerCount, followingCount);
        return ResponseEntity.ok(ApiResponse.success(response));
    }

    public static class FollowCountResponse {
        private long followerCount;
        private long followingCount;

        public FollowCountResponse(long followerCount, long followingCount) {
            this.followerCount = followerCount;
            this.followingCount = followingCount;
        }

        public long getFollowerCount() {
            return followerCount;
        }

        public long getFollowingCount() {
            return followingCount;
        }
    }
}
