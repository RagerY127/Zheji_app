package com.travel.planner.dto.request;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class PointExchangeRequest {
    @Min(value = 1, message = "兑换积分必须大于0")
    private Integer cost;
    
    @NotBlank(message = "兑换物品不能为空")
    private String item;
}
