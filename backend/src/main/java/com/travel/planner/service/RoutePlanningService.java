package com.travel.planner.service;

import com.travel.planner.dto.request.RoutePlanRequest;
import com.travel.planner.dto.response.POIDTO;
import com.travel.planner.dto.response.RoutePlanDTO;
import com.travel.planner.exception.BusinessException;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.POI;
import com.travel.planner.model.RouteSegment;
import com.travel.planner.model.TravelRoute;
import com.travel.planner.model.User;
import com.travel.planner.repository.POIRepository;
import com.travel.planner.repository.RouteSegmentRepository;
import com.travel.planner.repository.TravelRouteRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

@Service
public class RoutePlanningService {
    
    @Autowired
    private TravelRouteRepository routeRepository;
    
    @Autowired
    private POIRepository poiRepository;
    
    @Autowired
    private RouteSegmentRepository segmentRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private GaodeService gaodeService;
    
    @Transactional
    public RoutePlanDTO createRoute(Long userId, RoutePlanDTO dto) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        TravelRoute route = new TravelRoute();
        route.setUser(user);
        route.setName(dto.getName());
        route.setDescription(dto.getDescription());
        route.setStatus("draft");
        route.setStartDate(dto.getStartDate());
        route.setEndDate(dto.getEndDate());
        
        TravelRoute saved = routeRepository.save(route);
        return convertToDTO(saved);
    }
    
    public List<RoutePlanDTO> getUserRoutes(Long userId) {
        List<TravelRoute> routes = routeRepository.findByUserId(userId);
        return routes.stream().map(this::convertToDTO).collect(Collectors.toList());
    }
    
    public RoutePlanDTO getRouteById(Long routeId, Long userId) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权访问该路线");
        }
        
        return convertToDTO(route);
    }
    
    public List<RoutePlanDTO> getRoutesByStatus(Long userId, String status) {
        List<TravelRoute> routes = routeRepository.findByUserIdAndStatus(userId, status);
        return routes.stream().map(this::convertToDTO).collect(Collectors.toList());
    }
    
    public Map<String, List<RoutePlanDTO>> getHomeRoutes(Long userId) {
        List<TravelRoute> allRoutes = routeRepository.findByUserId(userId);
        
        Map<String, List<RoutePlanDTO>> result = new HashMap<>();
        result.put("finished", new ArrayList<>());
        result.put("editing", new ArrayList<>());
        result.put("traveling", new ArrayList<>());
        
        for (TravelRoute route : allRoutes) {
            RoutePlanDTO dto = convertToDTO(route);
            String status = route.getStatus();
            
            if ("finished".equals(status)) {
                result.get("finished").add(dto);
            } else if ("draft".equals(status) || "edit".equals(status) || "confirmed".equals(status)) {
                result.get("editing").add(dto);
            } else if ("traveling".equals(status)) {
                result.get("traveling").add(dto);
            }
        }
        
        return result;
    }
    
    @Transactional
    public RoutePlanDTO updateRoute(Long routeId, Long userId, RoutePlanDTO dto) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权修改该路线");
        }
        
        if (dto.getName() != null) route.setName(dto.getName());
        if (dto.getDescription() != null) route.setDescription(dto.getDescription());
        if (dto.getStartDate() != null) route.setStartDate(dto.getStartDate());
        if (dto.getEndDate() != null) route.setEndDate(dto.getEndDate());
        
        TravelRoute saved = routeRepository.save(route);
        return convertToDTO(saved);
    }
    
    @Transactional
    public void deleteRoute(Long routeId, Long userId) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权删除该路线");
        }
        
        routeRepository.delete(route);
    }
    
    @Transactional
    public RoutePlanDTO confirmRoute(Long routeId, Long userId) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权操作该路线");
        }
        
        if (!"draft".equals(route.getStatus()) && !"edit".equals(route.getStatus())) {
            throw new BusinessException("只有草稿或编辑中的路线可以确认");
        }
        
        route.setStatus("confirmed");
        TravelRoute saved = routeRepository.save(route);
        return convertToDTO(saved);
    }
    
    @Transactional
    public RoutePlanDTO startRoute(Long routeId, Long userId) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权操作该路线");
        }
        
        if (!"confirmed".equals(route.getStatus())) {
            throw new BusinessException("只有已确认的路线可以开始行程");
        }
        
        route.setStatus("traveling");
        route.setStartDate(LocalDate.now());
        TravelRoute saved = routeRepository.save(route);
        return convertToDTO(saved);
    }
    
    @Transactional
    public RoutePlanDTO finishRoute(Long routeId, Long userId) {
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        if (!route.getUser().getId().equals(userId)) {
            throw new BusinessException("无权操作该路线");
        }
        
        if (!"traveling".equals(route.getStatus())) {
            throw new BusinessException("只有进行中的路线可以结束");
        }
        
        route.setStatus("finished");
        route.setEndDate(LocalDate.now());
        TravelRoute saved = routeRepository.save(route);
        
        // 自动创建游记草稿
        createJournalDraft(route);
        
        return convertToDTO(saved);
    }
    
    @Transactional
    public RoutePlanDTO planRoute(Long userId, RoutePlanRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));

        // 根据坐标点创建POI
        List<POI> pois = new ArrayList<>();
        for (int i = 0; i < request.getCoordinates().size(); i++) {
            RoutePlanRequest.Coordinate coord = request.getCoordinates().get(i);
            POI poi = new POI();
            poi.setName("途经点" + (i + 1));
            poi.setLatitude(coord.getLatitude());
            poi.setLongitude(coord.getLongitude());
            pois.add(poi);
        }

        // 调用高德API规划路线
        String transportMode = request.getTransportMode() != null ? request.getTransportMode() : "driving";
        Map<String, Object> gaodeResult = gaodeService.calculateRoute(pois, transportMode);
        
        // 创建路线
        TravelRoute route = new TravelRoute();
        route.setUser(user);
        route.setName("规划路线-" + System.currentTimeMillis());
        route.setStatus("edit");
        route.setTotalDistance((Integer) gaodeResult.get("totalDistance"));
        route.setTotalDuration((Integer) gaodeResult.get("totalDuration"));
        
        TravelRoute savedRoute = routeRepository.save(route);
        
        // 保存路线段
        @SuppressWarnings("unchecked")
        List<Map<String, Object>> segments = (List<Map<String, Object>>) gaodeResult.get("segments");
        for (Map<String, Object> seg : segments) {
            RouteSegment segment = new RouteSegment();
            segment.setRoute(savedRoute);
            segment.setFromPoi(poiRepository.findById((Long) seg.get("fromPoiId"))
                    .orElseThrow(() -> new ResourceNotFoundException("POI不存在")));
            segment.setToPoi(poiRepository.findById((Long) seg.get("toPoiId"))
                    .orElseThrow(() -> new ResourceNotFoundException("POI不存在")));
            segment.setDistance((Integer) seg.get("distance"));
            segment.setDuration((Integer) seg.get("duration"));
            segment.setPolyline((String) seg.get("polyline"));
            segment.setTransportMode(transportMode);
            segmentRepository.save(segment);
        }
        
        return convertToDTO(savedRoute);
    }
    
    private void createJournalDraft(TravelRoute route) {
        // 这里调用JournalService创建游记草稿
        // 为避免循环依赖，暂时不实现，后续补充
    }
    
    private RoutePlanDTO convertToDTO(TravelRoute route) {
        RoutePlanDTO dto = new RoutePlanDTO();
        dto.setId(route.getId());
        dto.setName(route.getName());
        dto.setDescription(route.getDescription());
        dto.setStatus(route.getStatus());
        dto.setStartDate(route.getStartDate());
        dto.setEndDate(route.getEndDate());
        dto.setTotalDistance(route.getTotalDistance());
        dto.setTotalDuration(route.getTotalDuration());
        
        // 获取POI列表
        List<POI> pois = poiRepository.findByRouteIdOrderByDayNumberAscOrderIndexAsc(route.getId());
        List<POIDTO> poiDTOs = pois.stream().map(this::convertPOIToDTO).collect(Collectors.toList());
        dto.setPois(poiDTOs);
        
        return dto;
    }
    
    private POIDTO convertPOIToDTO(POI poi) {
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
