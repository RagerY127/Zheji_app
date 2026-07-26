package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class BrowseHistoryDTO {
    private Long id;
    private Long userId;
    private String targetType;
    private Long targetId;
    private String targetName;
    private LocalDateTime browsedAt;
}
