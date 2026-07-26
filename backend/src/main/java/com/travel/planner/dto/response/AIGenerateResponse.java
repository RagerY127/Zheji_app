package com.travel.planner.dto.response;

import lombok.Data;

@Data
public class AIGenerateResponse {
    private String message;
    private RoutePlanDTO route;
}
