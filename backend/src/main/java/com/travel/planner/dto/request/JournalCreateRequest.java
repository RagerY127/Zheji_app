package com.travel.planner.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

import java.util.List;

@Data
public class JournalCreateRequest {
    private Long routeId;
    
    @NotBlank(message = "标题不能为空")
    private String title;
    
    private String content;
    
    private Boolean isPublic = true;
    
    private List<String> tags;
}
