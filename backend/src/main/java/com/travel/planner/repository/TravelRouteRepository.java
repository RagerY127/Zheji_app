package com.travel.planner.repository;

import com.travel.planner.model.TravelRoute;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface TravelRouteRepository extends JpaRepository<TravelRoute, Long> {
    List<TravelRoute> findByUserId(Long userId);
    Page<TravelRoute> findByUserId(Long userId, Pageable pageable);
    List<TravelRoute> findByUserIdAndStatus(Long userId, String status);
    List<TravelRoute> findByStatus(String status);
}
