package com.travel.planner.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

@Entity
@Table(name = "route_segment")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class RouteSegment {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "route_id", nullable = false)
    private TravelRoute route;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "from_poi_id", nullable = false)
    private POI fromPoi;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "to_poi_id", nullable = false)
    private POI toPoi;
    
    @Column
    private Integer distance;
    
    @Column
    private Integer duration;
    
    @Column(length = 50000)
    private String polyline;
    
    @Column(name = "transport_mode", length = 20)
    private String transportMode;
}
