package com.travel.planner.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.travel.planner.model.POI;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;

import java.util.*;

@Service
public class GaodeService {
    
    private static final Logger logger = LoggerFactory.getLogger(GaodeService.class);
    
    @Value("${gaode.web-service-key}")
    private String webServiceKey;
    
    private final WebClient webClient;
    private final ObjectMapper objectMapper;
    
    public GaodeService(WebClient.Builder webClientBuilder, ObjectMapper objectMapper) {
        this.webClient = webClientBuilder.baseUrl("https://restapi.amap.com/v3").build();
        this.objectMapper = objectMapper;
    }
    
    /**
     * 计算路线
     * @param pois POI列表
     * @param transportMode 交通方式：driving/walking/bicycling
     * @return 路线结果，包含总距离、总时长、路线段信息
     */
    public Map<String, Object> calculateRoute(List<POI> pois, String transportMode) {
        if (pois == null || pois.size() < 2) {
            throw new IllegalArgumentException("至少需要2个POI才能规划路线");
        }
        
        Map<String, Object> result = new HashMap<>();
        List<Map<String, Object>> segments = new ArrayList<>();
        int totalDistance = 0;
        int totalDuration = 0;
        
        // 按顺序计算相邻POI之间的路线
        for (int i = 0; i < pois.size() - 1; i++) {
            POI fromPoi = pois.get(i);
            POI toPoi = pois.get(i + 1);
            
            Map<String, Object> segment = calculateSegment(fromPoi, toPoi, transportMode);
            segments.add(segment);
            
            totalDistance += (Integer) segment.get("distance");
            totalDuration += (Integer) segment.get("duration");
        }
        
        result.put("totalDistance", totalDistance);
        result.put("totalDuration", totalDuration);
        result.put("segments", segments);
        
        return result;
    }
    
    /**
     * 计算两个POI之间的路线段
     */
    private Map<String, Object> calculateSegment(POI fromPoi, POI toPoi, String transportMode) {
        try {
            String origin = fromPoi.getLongitude() + "," + fromPoi.getLatitude();
            String destination = toPoi.getLongitude() + "," + toPoi.getLatitude();
            
            String response = callGaodeAPI(origin, destination, transportMode);
            JsonNode jsonNode = objectMapper.readTree(response);
            
            if (!"1".equals(jsonNode.get("status").asText())) {
                logger.warn("高德API调用失败: {}", jsonNode.get("info").asText());
                return createMockSegment(fromPoi, toPoi);
            }
            
            JsonNode route = jsonNode.get("route");
            JsonNode paths = route.get("paths");
            
            if (paths == null || paths.isEmpty()) {
                return createMockSegment(fromPoi, toPoi);
            }
            
            JsonNode path = paths.get(0);
            int distance = path.get("distance").asInt();
            int duration = path.get("duration").asInt();
            
            String polyline = "";
            JsonNode steps = path.get("steps");
            if (steps != null && !steps.isEmpty()) {
                StringBuilder polylineBuilder = new StringBuilder();
                for (JsonNode step : steps) {
                    polylineBuilder.append(step.get("polyline").asText());
                }
                polyline = polylineBuilder.toString();
            }
            
            Map<String, Object> segment = new HashMap<>();
            segment.put("fromPoiId", fromPoi.getId());
            segment.put("toPoiId", toPoi.getId());
            segment.put("distance", distance);
            segment.put("duration", duration);
            segment.put("polyline", polyline);
            
            return segment;
            
        } catch (Exception e) {
            logger.error("计算路线段失败: {}", e.getMessage());
            return createMockSegment(fromPoi, toPoi);
        }
    }
    
    /**
     * 调用高德路线规划API
     */
    private String callGaodeAPI(String origin, String destination, String transportMode) {
        try {
            String path;
            switch (transportMode.toLowerCase()) {
                case "walking":
                    path = "/direction/walking";
                    break;
                case "bicycling":
                    path = "/direction/bicycling";
                    break;
                case "driving":
                default:
                    path = "/direction/driving";
                    break;
            }
            
            String response = webClient.get()
                    .uri(uriBuilder -> uriBuilder
                            .path(path)
                            .queryParam("key", webServiceKey)
                            .queryParam("origin", origin)
                            .queryParam("destination", destination)
                            .build())
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();
            
            logger.debug("高德API响应: {}", response);
            return response;
            
        } catch (Exception e) {
            logger.error("调用高德API失败: {}", e.getMessage());
            throw e;
        }
    }
    
    /**
     * 创建模拟路线段（当API调用失败时使用）
     */
    private Map<String, Object> createMockSegment(POI fromPoi, POI toPoi) {
        // 使用简单的距离估算（基于经纬度）
        double distance = calculateDistance(
                fromPoi.getLatitude(), fromPoi.getLongitude(),
                toPoi.getLatitude(), toPoi.getLongitude()
        );
        
        int distanceMeters = (int) (distance * 1000);
        int durationSeconds = (int) (distanceMeters / 10.0); // 假设平均速度10m/s
        
        Map<String, Object> segment = new HashMap<>();
        segment.put("fromPoiId", fromPoi.getId());
        segment.put("toPoiId", toPoi.getId());
        segment.put("distance", distanceMeters);
        segment.put("duration", durationSeconds);
        segment.put("polyline", "");
        
        return segment;
    }
    
    /**
     * 使用Haversine公式计算两点之间的距离（单位：公里）
     */
    private double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
        final int R = 6371; // 地球半径（公里）
        
        double latDistance = Math.toRadians(lat2 - lat1);
        double lonDistance = Math.toRadians(lon2 - lon1);
        
        double a = Math.sin(latDistance / 2) * Math.sin(latDistance / 2)
                + Math.cos(Math.toRadians(lat1)) * Math.cos(Math.toRadians(lat2))
                * Math.sin(lonDistance / 2) * Math.sin(lonDistance / 2);
        
        double c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
        
        return R * c;
    }
    
    /**
     * 地理编码：将地址转换为经纬度
     * @param name 地点名称
     * @param address 详细地址（可选）
     * @return 包含latitude、longitude、address的Map
     */
    public Map<String, Object> geocode(String name, String address) {
        try {
            String query = address != null && !address.isEmpty() ? address : name;
            
            String response = webClient.get()
                    .uri(uriBuilder -> uriBuilder
                            .path("/geocode/geo")
                            .queryParam("key", webServiceKey)
                            .queryParam("address", query)
                            .build())
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();
            
            JsonNode jsonNode = objectMapper.readTree(response);
            
            if ("1".equals(jsonNode.get("status").asText())) {
                JsonNode geocodes = jsonNode.get("geocodes");
                if (geocodes != null && !geocodes.isEmpty()) {
                    JsonNode geocode = geocodes.get(0);
                    String location = geocode.get("location").asText();
                    String[] coords = location.split(",");
                    
                    Map<String, Object> result = new HashMap<>();
                    result.put("longitude", Double.parseDouble(coords[0]));
                    result.put("latitude", Double.parseDouble(coords[1]));
                    result.put("address", geocode.has("formatted_address") 
                            ? geocode.get("formatted_address").asText() : address);
                    return result;
                }
            }
            
            logger.warn("高德地理编码失败: {}", jsonNode.get("info").asText());
            return createEmptyGeocode(name, address);
        } catch (Exception e) {
            logger.error("地理编码失败: {}", e.getMessage());
            return createEmptyGeocode(name, address);
        }
    }
    
    private Map<String, Object> createEmptyGeocode(String name, String address) {
        Map<String, Object> result = new HashMap<>();
        result.put("latitude", null);
        result.put("longitude", null);
        result.put("address", address != null ? address : name);
        return result;
    }

    /**
     * 根据坐标列表计算路线（用于行程确认页）
     * @param coordinates 坐标列表
     * @param transportMode 交通方式
     * @return 包含总距离、总时长、各段路线信息的Map
     */
    public Map<String, Object> calculateRouteByCoordinates(
            List<com.travel.planner.dto.request.RoutePlanRequest.Coordinate> coordinates,
            String transportMode) {
        if (coordinates == null || coordinates.size() < 2) {
            throw new IllegalArgumentException("至少需要2个坐标点");
        }

        Map<String, Object> result = new HashMap<>();
        List<Map<String, Object>> segments = new ArrayList<>();
        int totalDistance = 0;
        int totalDuration = 0;

        for (int i = 0; i < coordinates.size() - 1; i++) {
            var from = coordinates.get(i);
            var to = coordinates.get(i + 1);

            Map<String, Object> segment = calculateSegmentByCoords(
                    from.getLatitude(), from.getLongitude(),
                    to.getLatitude(), to.getLongitude(),
                    transportMode, i);

            segments.add(segment);
            totalDistance += (Integer) segment.get("distance");
            totalDuration += (Integer) segment.get("duration");
        }

        result.put("totalDistance", totalDistance);
        result.put("totalDuration", totalDuration);
        result.put("segments", segments);
        return result;
    }

    private Map<String, Object> calculateSegmentByCoords(
            double fromLat, double fromLng, double toLat, double toLng,
            String transportMode, int index) {
        try {
            String origin = fromLng + "," + fromLat;
            String destination = toLng + "," + toLat;

            String response = callGaodeAPI(origin, destination, transportMode);
            JsonNode jsonNode = objectMapper.readTree(response);

            if ("1".equals(jsonNode.get("status").asText())) {
                JsonNode route = jsonNode.get("route");
                JsonNode paths = route.get("paths");

                if (paths != null && !paths.isEmpty()) {
                    JsonNode path = paths.get(0);
                    int distance = path.get("distance").asInt();
                    int duration = path.get("duration").asInt();

                    String polyline = "";
                    JsonNode steps = path.get("steps");
                    if (steps != null && !steps.isEmpty()) {
                        StringBuilder sb = new StringBuilder();
                        for (JsonNode step : steps) {
                            sb.append(step.get("polyline").asText());
                        }
                        polyline = sb.toString();
                    }

                    Map<String, Object> segment = new HashMap<>();
                    segment.put("index", index);
                    segment.put("distance", distance);
                    segment.put("duration", duration);
                    segment.put("polyline", polyline);
                    return segment;
                }
            }

            logger.warn("高德API调用失败: {}", jsonNode.get("info").asText());
        } catch (Exception e) {
            logger.error("计算路线段失败: {}", e.getMessage());
        }

        // fallback
        double dist = calculateDistance(fromLat, fromLng, toLat, toLng);
        int distM = (int) (dist * 1000);
        int durS = (int) (distM / 10.0);

        Map<String, Object> segment = new HashMap<>();
        segment.put("index", index);
        segment.put("distance", distM);
        segment.put("duration", durS);
        segment.put("polyline", "");
        return segment;
    }
}
