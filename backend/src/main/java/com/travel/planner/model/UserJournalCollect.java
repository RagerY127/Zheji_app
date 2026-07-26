package com.travel.planner.model;

import jakarta.persistence.*;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.AllArgsConstructor;

import java.time.LocalDateTime;

@Entity
@Table(name = "user_journal_collect")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class UserJournalCollect {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "user_id", nullable = false)
    private User user;
    
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "journal_id", nullable = false)
    private TravelJournal journal;
    
    @Column(name = "collected_at")
    private LocalDateTime collectedAt;
    
    @PrePersist
    protected void onCreate() {
        collectedAt = LocalDateTime.now();
    }
}
