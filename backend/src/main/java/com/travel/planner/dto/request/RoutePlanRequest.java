package com.travel.planner.dto.request;

import lombok.Data;

import java.util.List;

@Data
public class RoutePlanRequest {
    
    /**
     * 坐标点列表，每个点包含 latitude 和 longitude
     */
    private List<Coordinate> coordinates;
    
    /**
     * 交通方式：driving / walking / bicycling
     */
    private String transportMode = "driving";
    
    @Data
    public static class Coordinate {
        private Double latitude;
        private Double longitude;
    }
}
