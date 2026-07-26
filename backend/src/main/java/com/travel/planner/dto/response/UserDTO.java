package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class UserDTO {
    private Long id;
    private String nickname;
    private String avatar;
    private String email;
    private String phone;
    private Integer points;
    private String language;
    private Boolean isPhotographer;
    private String photographerStatus;
    private LocalDateTime createdAt;
}
