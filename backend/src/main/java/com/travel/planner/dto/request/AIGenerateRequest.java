package com.travel.planner.dto.request;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class AIGenerateRequest {
    @NotBlank(message = "提示词不能为空")
    private String prompt;
}
