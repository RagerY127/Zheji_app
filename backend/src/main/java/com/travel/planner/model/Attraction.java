package com.travel.planner.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Entity
@Table(name = "attraction")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Attraction {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(nullable = false, length = 100)
    private String name;
    
    @Column(nullable = false, length = 50)
    private String country;
    
    @Column(nullable = false, length = 50)
    private String province;
    
    @Column(nullable = false, length = 50)
    private String city;
    
    @Column(nullable = false, length = 50)
    private String district;
    
    @Column(nullable = false, length = 200)
    private String address;
    
    @Column(nullable = false, precision = 10, scale = 6)
    private BigDecimal latitude;
    
    @Column(nullable = false, precision = 10, scale = 6)
    private BigDecimal longitude;
    
    @Column(length = 500)
    private String imageUrl;
    
    @Column(columnDefinition = "TEXT")
    private String description;
    
    @Column(name = "ticket_price", precision = 10, scale = 2)
    private BigDecimal ticketPrice;
    
    @Column(name = "ticket_note", length = 200)
    private String ticketNote;
    
    @Column(name = "xiaohongshu_summary", columnDefinition = "TEXT")
    private String xiaohongshuSummary;
    
    @Column(name = "xiaohongshu_links", columnDefinition = "TEXT")
    private String xiaohongshuLinks;
    
    @Column(name = "category", length = 50)
    private String category;
    
    @Column(name = "rating")
    private Double rating;
    
    @Column(name = "visit_count")
    private Integer visitCount = 0;
    
    @Column(name = "is_popular")
    private Boolean isPopular = false;
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @Column(name = "updated_at")
    private LocalDateTime updatedAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
        updatedAt = LocalDateTime.now();
    }
    
    @PreUpdate
    protected void onUpdate() {
        updatedAt = LocalDateTime.now();
    }
}
