package com.travel.planner.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "poi")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class POI {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "route_id", nullable = false)
    private TravelRoute route;
    
    @Column(nullable = false, length = 100)
    private String name;
    
    @Column(nullable = false)
    private Double latitude;
    
    @Column(nullable = false)
    private Double longitude;
    
    @Column(length = 200)
    private String address;
    
    @Column(name = "day_number")
    private Integer dayNumber = 1;
    
    @Column(name = "order_index")
    private Integer orderIndex = 0;
    
    @Column(length = 20)
    private String color = "#8b2252";
    
    @Column(name = "entrance_lat")
    private Double entranceLat;
    
    @Column(name = "entrance_lng")
    private Double entranceLng;
    
    @Column(length = 2000)
    private String notes;
    
    @Column(length = 200)
    private String description;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
    }
}
