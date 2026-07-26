package com.travel.planner.dto.response;

import lombok.Data;

@Data
public class POIDTO {
    private Long id;
    private Long routeId;
    private String name;
    private Double latitude;
    private Double longitude;
    private String address;
    private Integer dayNumber;
    private Integer orderIndex;
    private String color;
    private Double entranceLat;
    private Double entranceLng;
    private String notes;
    private String description;
}
