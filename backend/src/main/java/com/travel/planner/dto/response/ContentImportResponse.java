package com.travel.planner.dto.response;

import lombok.Data;
import java.util.List;

@Data
public class ContentImportResponse {
    private Long routeId;
    private String routeName;
    private String description;
    private List<ImportedPOI> pois;

    @Data
    public static class ImportedPOI {
        private String name;
        private Double latitude;
        private Double longitude;
        private String address;
        private Integer dayNumber;
        private Integer orderIndex;
        private String notes;
    }
}
