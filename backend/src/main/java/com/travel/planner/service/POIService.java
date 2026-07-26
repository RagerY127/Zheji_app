package com.travel.planner.service;

import com.travel.planner.dto.response.POIDTO;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.POI;
import com.travel.planner.model.TravelRoute;
import com.travel.planner.repository.POIRepository;
import com.travel.planner.repository.TravelRouteRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class POIService {
    
    @Autowired
    private POIRepository poiRepository;
    
    @Autowired
    private TravelRouteRepository routeRepository;
    
    public POIDTO createPOI(Long routeId, POIDTO dto) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        POI poi = new POI();
        poi.setRoute(route);
        poi.setName(dto.getName());
        poi.setLatitude(dto.getLatitude());
        poi.setLongitude(dto.getLongitude());
        poi.setAddress(dto.getAddress());
        poi.setDayNumber(dto.getDayNumber());
        poi.setOrderIndex(dto.getOrderIndex());
        poi.setColor(dto.getColor());
        poi.setEntranceLat(dto.getEntranceLat());
        poi.setEntranceLng(dto.getEntranceLng());
        poi.setNotes(dto.getNotes());
        poi.setDescription(dto.getDescription());
        
        POI saved = poiRepository.save(poi);
        return convertToDTO(saved);
    }
    
    public POIDTO getPOIById(Long id) {
        POI poi = poiRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("POI不存在"));
        return convertToDTO(poi);
    }
    
    public List<POIDTO> getPOIsByRouteId(Long routeId) {
        List<POI> pois = poiRepository.findByRouteIdOrderByDayNumberAscOrderIndexAsc(routeId);
        return pois.stream().map(this::convertToDTO).collect(Collectors.toList());
    }
    
    public POIDTO updatePOI(Long id, POIDTO dto) {
        POI poi = poiRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("POI不存在"));
        
        if (dto.getName() != null) poi.setName(dto.getName());
        if (dto.getLatitude() != null) poi.setLatitude(dto.getLatitude());
        if (dto.getLongitude() != null) poi.setLongitude(dto.getLongitude());
        if (dto.getAddress() != null) poi.setAddress(dto.getAddress());
        if (dto.getDayNumber() != null) poi.setDayNumber(dto.getDayNumber());
        if (dto.getOrderIndex() != null) poi.setOrderIndex(dto.getOrderIndex());
        if (dto.getColor() != null) poi.setColor(dto.getColor());
        if (dto.getEntranceLat() != null) poi.setEntranceLat(dto.getEntranceLat());
        if (dto.getEntranceLng() != null) poi.setEntranceLng(dto.getEntranceLng());
        if (dto.getNotes() != null) poi.setNotes(dto.getNotes());
        if (dto.getDescription() != null) poi.setDescription(dto.getDescription());
        
        POI saved = poiRepository.save(poi);
        return convertToDTO(saved);
    }
    
    public void deletePOI(Long id) {
        POI poi = poiRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("POI不存在"));
        poiRepository.delete(poi);
    }
    
    private POIDTO convertToDTO(POI poi) {
        POIDTO dto = new POIDTO();
        dto.setId(poi.getId());
        dto.setRouteId(poi.getRoute().getId());
        dto.setName(poi.getName());
        dto.setLatitude(poi.getLatitude());
        dto.setLongitude(poi.getLongitude());
        dto.setAddress(poi.getAddress());
        dto.setDayNumber(poi.getDayNumber());
        dto.setOrderIndex(poi.getOrderIndex());
        dto.setColor(poi.getColor());
        dto.setEntranceLat(poi.getEntranceLat());
        dto.setEntranceLng(poi.getEntranceLng());
        dto.setNotes(poi.getNotes());
        dto.setDescription(poi.getDescription());
        return dto;
    }
}
