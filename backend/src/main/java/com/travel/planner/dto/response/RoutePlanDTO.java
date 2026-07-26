package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDate;
import java.util.List;

@Data
public class RoutePlanDTO {
    private Long id;
    private String name;
    private String description;
    private String status;
    private LocalDate startDate;
    private LocalDate endDate;
    private Integer totalDistance;
    private Integer totalDuration;
    private List<POIDTO> pois;
}
