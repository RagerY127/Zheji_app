package com.travel.planner.repository;

import com.travel.planner.model.UserJournalCollect;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserJournalCollectRepository extends JpaRepository<UserJournalCollect, Long> {
    Page<UserJournalCollect> findByUserIdOrderByCollectedAtDesc(Long userId, Pageable pageable);
    List<UserJournalCollect> findByUserId(Long userId);
    Optional<UserJournalCollect> findByUserIdAndJournalId(Long userId, Long journalId);
    boolean existsByUserIdAndJournalId(Long userId, Long journalId);
    void deleteByUserIdAndJournalId(Long userId, Long journalId);
}
