package com.travel.planner.service;

import com.travel.planner.dto.response.AttractionDTO;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.Attraction;
import com.travel.planner.repository.AttractionRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
public class AttractionService {

    @Autowired
    private AttractionRepository attractionRepository;

    public Page<AttractionDTO> getAttractions(String country, String city, String district,
                                               String category, String keyword, Pageable pageable) {
        if (country == null) country = "中国";
        if (city == null) city = "北京";
        return attractionRepository.searchAttractions(country, city, district, category, keyword, pageable)
                .map(this::convertToDTO);
    }

    public AttractionDTO getAttractionById(Long id) {
        Attraction attraction = attractionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("景点不存在"));
        return convertToDTO(attraction);
    }

    public List<AttractionDTO> getPopularAttractions() {
        return attractionRepository.findByIsPopularTrue().stream()
                .map(this::convertToDTO)
                .toList();
    }

    public List<String> getCountries() {
        return attractionRepository.findDistinctCountry();
    }

    public List<String> getCities(String country) {
        return attractionRepository.findDistinctCityByCountry(country);
    }

    public List<String> getDistricts(String country, String city) {
        return attractionRepository.findDistinctDistrictByCountryAndCity(country, city);
    }

    public List<String> getCategories(String country, String city) {
        return attractionRepository.findDistinctCategoryByCountryAndCity(country, city);
    }

    @Transactional
    public AttractionDTO incrementVisitCount(Long id) {
        Attraction attraction = attractionRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("景点不存在"));
        attraction.setVisitCount(attraction.getVisitCount() + 1);
        Attraction saved = attractionRepository.save(attraction);
        return convertToDTO(saved);
    }

    private AttractionDTO convertToDTO(Attraction attraction) {
        AttractionDTO dto = new AttractionDTO();
        dto.setId(attraction.getId());
        dto.setName(attraction.getName());
        dto.setCountry(attraction.getCountry());
        dto.setProvince(attraction.getProvince());
        dto.setCity(attraction.getCity());
        dto.setDistrict(attraction.getDistrict());
        dto.setAddress(attraction.getAddress());
        dto.setLatitude(attraction.getLatitude());
        dto.setLongitude(attraction.getLongitude());
        dto.setImageUrl(attraction.getImageUrl());
        dto.setDescription(attraction.getDescription());
        dto.setTicketPrice(attraction.getTicketPrice());
        dto.setTicketNote(attraction.getTicketNote());
        dto.setXiaohongshuSummary(attraction.getXiaohongshuSummary());
        dto.setXiaohongshuLinks(attraction.getXiaohongshuLinks());
        dto.setCategory(attraction.getCategory());
        dto.setRating(attraction.getRating());
        dto.setVisitCount(attraction.getVisitCount());
        dto.setIsPopular(attraction.getIsPopular());
        dto.setCreatedAt(attraction.getCreatedAt());
        return dto;
    }
}
