package com.travel.planner.dto.response;

import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class AttractionDTO {
    private Long id;
    private String name;
    private String country;
    private String province;
    private String city;
    private String district;
    private String address;
    private BigDecimal latitude;
    private BigDecimal longitude;
    private String imageUrl;
    private String description;
    private BigDecimal ticketPrice;
    private String ticketNote;
    private String xiaohongshuSummary;
    private String xiaohongshuLinks;
    private String category;
    private Double rating;
    private Integer visitCount;
    private Boolean isPopular;
    private LocalDateTime createdAt;
}
