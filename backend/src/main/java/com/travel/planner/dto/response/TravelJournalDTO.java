package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDateTime;
import java.util.List;

@Data
public class TravelJournalDTO {
    private Long id;
    private Long routeId;
    private Long userId;
    private String userNickname;
    private String title;
    private String content;
    private Boolean isPublic;
    private List<String> tags;
    private Integer likeCount;
    private Integer collectCount;
    private String status;
    private List<JournalImageDTO> images;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
