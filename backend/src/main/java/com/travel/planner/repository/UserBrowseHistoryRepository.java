package com.travel.planner.repository;

import com.travel.planner.model.UserBrowseHistory;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface UserBrowseHistoryRepository extends JpaRepository<UserBrowseHistory, Long> {
    Page<UserBrowseHistory> findByUserIdOrderByBrowsedAtDesc(Long userId, Pageable pageable);
    List<UserBrowseHistory> findByUserId(Long userId);
    void deleteByUserId(Long userId);
}
