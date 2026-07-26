package com.travel.planner.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "photographer")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class Photographer {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @OneToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @Column(length = 500)
    private String bio;
    
    @Column(length = 200)
    private String specialty;
    
    @Column(name = "service_areas", length = 200)
    private String serviceAreas;
    
    @Column(name = "portfolio_urls", columnDefinition = "TEXT")
    private String portfolioUrls;
    
    @Column(length = 20)
    private String status = "pending";
    
    @Column(name = "created_at")
    private LocalDateTime createdAt;
    
    @PrePersist
    protected void onCreate() {
        createdAt = LocalDateTime.now();
    }
}
