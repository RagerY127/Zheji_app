package com.travel.planner.repository;

import com.travel.planner.model.Attraction;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface AttractionRepository extends JpaRepository<Attraction, Long> {
    
    Page<Attraction> findByCountryAndCity(String country, String city, Pageable pageable);
    
    Page<Attraction> findByCountryAndCityAndDistrict(String country, String city, String district, Pageable pageable);
    
    Page<Attraction> findByCategory(String category, Pageable pageable);
    
    List<Attraction> findByIsPopularTrue();
    
    @Query("SELECT a FROM Attraction a WHERE a.country = :country AND a.city = :city " +
           "AND (:district IS NULL OR a.district = :district) " +
           "AND (:category IS NULL OR a.category = :category) " +
           "AND (:keyword IS NULL OR :keyword = '' OR a.name LIKE %:keyword% OR a.description LIKE %:keyword%)")
    Page<Attraction> searchAttractions(
            @Param("country") String country,
            @Param("city") String city,
            @Param("district") String district,
            @Param("category") String category,
            @Param("keyword") String keyword,
            Pageable pageable);
    
    List<String> findDistinctDistrictByCountryAndCity(String country, String city);
    
    List<String> findDistinctCategoryByCountryAndCity(String country, String city);
}
