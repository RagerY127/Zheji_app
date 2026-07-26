package com.travel.planner.repository;

import com.travel.planner.model.TravelJournal;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TravelJournalRepository extends JpaRepository<TravelJournal, Long> {
    List<TravelJournal> findByUserId(Long userId);
    Page<TravelJournal> findByUserId(Long userId, Pageable pageable);
    List<TravelJournal> findByRouteId(Long routeId);
    Page<TravelJournal> findByIsPublicTrue(Pageable pageable);
}
