package com.travel.planner.dto.request;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class BrowseRecordRequest {
    @NotBlank(message = "目标类型不能为空")
    private String targetType;
    
    @NotNull(message = "目标ID不能为空")
    private Long targetId;
}
