package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class FollowDTO {
    private Long id;
    private Long followerId;
    private String followerNickname;
    private String followerAvatar;
    private Long followingId;
    private String followingNickname;
    private String followingAvatar;
    private LocalDateTime createdAt;
}
