package com.travel.planner.dto.request;

import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.util.List;

@Data
public class RoutePlanRequest {
    @NotNull(message = "天数不能为空")
    private Integer dayNumber;
    
    private String preference;
    
    @NotEmpty(message = "POI列表不能为空")
    private List<Long> poiIds;
}
