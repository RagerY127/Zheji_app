package com.travel.planner.repository;

import com.travel.planner.model.JournalImage;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface JournalImageRepository extends JpaRepository<JournalImage, Long> {
    List<JournalImage> findByJournalId(Long journalId);
    List<JournalImage> findByJournalIdOrderByOrderIndexAsc(Long journalId);
    List<JournalImage> findByPoiId(Long poiId);
}
