package com.travel.planner.dto.request;

import lombok.Data;

import java.util.List;

@Data
public class JournalUpdateRequest {
    private String title;
    private String content;
    private Boolean isPublic;
    private List<String> tags;
}
