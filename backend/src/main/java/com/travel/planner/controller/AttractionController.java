package com.travel.planner.controller;

import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.AttractionDTO;
import com.travel.planner.service.AttractionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/attractions")
public class AttractionController {

    @Autowired
    private AttractionService attractionService;

    @GetMapping
    public ResponseEntity<ApiResponse<Page<AttractionDTO>>> getAttractions(
            @RequestParam(required = false) String country,
            @RequestParam(required = false) String city,
            @RequestParam(required = false) String district,
            @RequestParam(required = false) String category,
            @RequestParam(required = false) String keyword,
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        Pageable pageable = PageRequest.of(page, size, Sort.by("visitCount").descending());
        Page<AttractionDTO> attractions = attractionService.getAttractions(
                country, city, district, category, keyword, pageable);
        return ResponseEntity.ok(ApiResponse.success(attractions));
    }

    @GetMapping("/{id}")
    public ResponseEntity<ApiResponse<AttractionDTO>> getAttractionById(@PathVariable Long id) {
        AttractionDTO attraction = attractionService.getAttractionById(id);
        return ResponseEntity.ok(ApiResponse.success(attraction));
    }

    @GetMapping("/popular")
    public ResponseEntity<ApiResponse<List<AttractionDTO>>> getPopularAttractions() {
        List<AttractionDTO> attractions = attractionService.getPopularAttractions();
        return ResponseEntity.ok(ApiResponse.success(attractions));
    }

    @GetMapping("/countries")
    public ResponseEntity<ApiResponse<List<String>>> getCountries() {
        List<String> countries = attractionService.getCountries();
        return ResponseEntity.ok(ApiResponse.success(countries));
    }

    @GetMapping("/cities")
    public ResponseEntity<ApiResponse<List<String>>> getCities(
            @RequestParam String country) {
        List<String> cities = attractionService.getCities(country);
        return ResponseEntity.ok(ApiResponse.success(cities));
    }

    @GetMapping("/districts")
    public ResponseEntity<ApiResponse<List<String>>> getDistricts(
            @RequestParam(defaultValue = "中国") String country,
            @RequestParam(defaultValue = "北京") String city) {
        List<String> districts = attractionService.getDistricts(country, city);
        return ResponseEntity.ok(ApiResponse.success(districts));
    }

    @GetMapping("/categories")
    public ResponseEntity<ApiResponse<List<String>>> getCategories(
            @RequestParam(defaultValue = "中国") String country,
            @RequestParam(defaultValue = "北京") String city) {
        List<String> categories = attractionService.getCategories(country, city);
        return ResponseEntity.ok(ApiResponse.success(categories));
    }

    @PostMapping("/{id}/visit")
    public ResponseEntity<ApiResponse<AttractionDTO>> incrementVisitCount(@PathVariable Long id) {
        AttractionDTO attraction = attractionService.incrementVisitCount(id);
        return ResponseEntity.ok(ApiResponse.success(attraction));
    }
}
