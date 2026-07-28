package com.travel.planner.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class ContentImportRequest {
    @NotBlank(message = "输入内容不能为空")
    private String input;
}
