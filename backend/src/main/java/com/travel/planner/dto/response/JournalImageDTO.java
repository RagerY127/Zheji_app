package com.travel.planner.dto.response;

import lombok.Data;

@Data
public class JournalImageDTO {
    private Long id;
    private Long journalId;
    private Long poiId;
    private String imageUrl;
    private String description;
    private Integer orderIndex;
}
