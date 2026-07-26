package com.travel.planner.repository;

import com.travel.planner.model.POI;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface POIRepository extends JpaRepository<POI, Long> {
    List<POI> findByRouteId(Long routeId);
    List<POI> findByRouteIdOrderByDayNumberAscOrderIndexAsc(Long routeId);
}
