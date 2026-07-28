package com.travel.planner.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.travel.planner.dto.response.ContentImportResponse;
import com.travel.planner.exception.BusinessException;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.POI;
import com.travel.planner.model.TravelRoute;
import com.travel.planner.model.User;
import com.travel.planner.repository.POIRepository;
import com.travel.planner.repository.TravelRouteRepository;
import com.travel.planner.repository.UserRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.reactive.function.client.WebClient;

import java.util.*;
import java.util.regex.Pattern;

@Service
public class ContentImportService {
    
    private static final Logger logger = LoggerFactory.getLogger(ContentImportService.class);
    
    @Value("${azure.openai.endpoint}")
    private String azureOpenAiEndpoint;
    
    @Value("${azure.openai.api-key}")
    private String azureOpenAiApiKey;
    
    @Value("${azure.openai.deployment-name}")
    private String azureOpenAiDeploymentName;
    
    @Value("${azure.openai.api-version}")
    private String azureOpenAiApiVersion;
    
    @Autowired
    private TravelRouteRepository routeRepository;
    
    @Autowired
    private POIRepository poiRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private GaodeService gaodeService;
    
    private final WebClient webClient;
    private final ObjectMapper objectMapper;
    
    private static final Pattern URL_PATTERN = Pattern.compile(
        "^(https?://)?([\\w-]+\\.)+[\\w-]+(/[\\w-./?%&=]*)?$"
    );
    
    public ContentImportService(WebClient.Builder webClientBuilder, ObjectMapper objectMapper) {
        this.webClient = webClientBuilder.build();
        this.objectMapper = objectMapper;
    }
    
    /**
     * 导入内容：支持URL或内部路线UID
     */
    @Transactional
    public ContentImportResponse importContent(Long userId, String input) {
        input = input.trim();
        
        if (isInternalRouteUid(input)) {
            return importFromInternalRoute(userId, input);
        } else if (isUrl(input)) {
            return importFromUrl(userId, input);
        } else {
            throw new BusinessException("输入格式不正确，请输入有效的URL或路线UID");
        }
    }
    
    /**
     * 从内部路线UID导入
     */
    private ContentImportResponse importFromInternalRoute(Long userId, String uid) {
        Long routeId = Long.parseLong(uid);
        
        TravelRoute route = routeRepository.findById(routeId)
                .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
        
        List<POI> pois = poiRepository.findByRouteIdOrderByDayNumberAscOrderIndexAsc(routeId);
        
        ContentImportResponse response = new ContentImportResponse();
        response.setRouteId(route.getId());
        response.setRouteName(route.getName());
        response.setDescription(route.getDescription());
        
        List<ContentImportResponse.ImportedPOI> importedPois = new ArrayList<>();
        for (POI poi : pois) {
            ContentImportResponse.ImportedPOI importedPOI = new ContentImportResponse.ImportedPOI();
            importedPOI.setName(poi.getName());
            importedPOI.setLatitude(poi.getLatitude());
            importedPOI.setLongitude(poi.getLongitude());
            importedPOI.setAddress(poi.getAddress());
            importedPOI.setDayNumber(poi.getDayNumber());
            importedPOI.setOrderIndex(poi.getOrderIndex());
            importedPOI.setNotes(poi.getNotes());
            importedPois.add(importedPOI);
        }
        response.setPois(importedPois);
        
        return response;
    }
    
    /**
     * 从URL导入
     */
    @Transactional
    public ContentImportResponse importFromUrl(Long userId, String url) {
        // 1. 抓取网页内容
        String pageContent = fetchWebPageContent(url);
        
        // 2. 使用GPT提取地名和位置信息
        List<Map<String, String>> locations = extractLocationsWithGPT(pageContent);
        
        // 3. 使用高德地理编码获取坐标
        List<ContentImportResponse.ImportedPOI> pois = geocodeLocations(locations);
        
        // 4. 创建路线并保存到用户个人名下
        TravelRoute route = createRouteForUser(userId, url, pois);
        
        ContentImportResponse response = new ContentImportResponse();
        response.setRouteId(route.getId());
        response.setRouteName(route.getName());
        response.setDescription(route.getDescription());
        response.setPois(pois);
        
        return response;
    }
    
    /**
     * 抓取网页内容
     */
    private String fetchWebPageContent(String url) {
        try {
            String response = webClient.get()
                    .uri(url)
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();
            
            // 简单的HTML清理，提取文本内容
            return cleanHtml(response);
        } catch (Exception e) {
            logger.error("抓取网页内容失败: {}", e.getMessage());
            throw new BusinessException("无法抓取网页内容，请检查URL是否正确");
        }
    }
    
    /**
     * 简单的HTML清理
     */
    private String cleanHtml(String html) {
        // 移除script和style标签
        html = html.replaceAll("(?is)<script.*?</script>", "");
        html = html.replaceAll("(?is)<style.*?</style>", "");
        // 移除HTML标签
        html = html.replaceAll("<[^>]+>", " ");
        // 移除多余的空白
        html = html.replaceAll("\\s+", " ").trim();
        return html;
    }
    
    /**
     * 使用GPT提取地名和位置信息
     */
    private List<Map<String, String>> extractLocationsWithGPT(String content) {
        try {
            String prompt = buildExtractionPrompt(content);
            String gptResponse = callAzureOpenAI(prompt);
            
            return parseGPTResponse(gptResponse);
        } catch (Exception e) {
            logger.error("GPT分析失败: {}", e.getMessage());
            throw new BusinessException("内容分析失败，请稍后重试");
        }
    }
    
    /**
     * 构建GPT提示词
     */
    private String buildExtractionPrompt(String content) {
        return String.format("""
            你是一个旅游路线规划助手。请从以下网页内容中提取所有提到的地名和景点，按游览顺序排列。
            
            对于每个地点，请提供：
            1. name: 地点名称
            2. address: 详细地址（如果文中提到）
            3. dayNumber: 第几天游览（如果文中提到时间安排）
            4. notes: 备注信息（如建议游览时长、特色等）
            
            请以JSON数组格式返回，格式如下：
            [
              {
                "name": "地点名称",
                "address": "详细地址",
                "dayNumber": 1,
                "notes": "备注"
              }
            ]
            
            如果文中没有明确的天数安排，所有地点的dayNumber都设为1。
            
            网页内容：
            %s
            
            请直接返回JSON数组，不要添加其他说明文字。
            """, content.length() > 3000 ? content.substring(0, 3000) : content);
    }
    
    /**
     * 调用Azure OpenAI
     */
    private String callAzureOpenAI(String prompt) {
        try {
            String requestBody = objectMapper.writeValueAsString(Map.of(
                "messages", List.of(
                    Map.of("role", "system", "content", "你是一个旅游路线规划助手，擅长从文本中提取地点信息。"),
                    Map.of("role", "user", "content", prompt)
                ),
                "temperature", 0.3,
                "max_tokens", 2000
            ));
            
            String response = webClient.post()
                    .uri(azureOpenAiEndpoint + "openai/deployments/" + azureOpenAiDeploymentName + "/chat/completions?api-version=" + azureOpenAiApiVersion)
                    .header("api-key", azureOpenAiApiKey)
                    .header("Content-Type", "application/json")
                    .bodyValue(requestBody)
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();
            
            JsonNode jsonNode = objectMapper.readTree(response);
            return jsonNode.get("choices").get(0).get("message").get("content").asText();
        } catch (Exception e) {
            logger.error("调用Azure OpenAI失败: {}", e.getMessage());
            throw new BusinessException("AI分析服务暂时不可用");
        }
    }
    
    /**
     * 解析GPT响应
     */
    private List<Map<String, String>> parseGPTResponse(String response) {
        try {
            // 清理可能的markdown格式
            response = response.trim();
            if (response.startsWith("```")) {
                response = response.replaceAll("^```json\\s*", "").replaceAll("\\s*```$", "").trim();
            }
            
            JsonNode jsonNode = objectMapper.readTree(response);
            List<Map<String, String>> locations = new ArrayList<>();
            
            for (JsonNode item : jsonNode) {
                Map<String, String> location = new HashMap<>();
                location.put("name", item.has("name") ? item.get("name").asText() : "");
                location.put("address", item.has("address") ? item.get("address").asText() : "");
                location.put("dayNumber", item.has("dayNumber") ? item.get("dayNumber").asText() : "1");
                location.put("notes", item.has("notes") ? item.get("notes").asText() : "");
                locations.add(location);
            }
            
            return locations;
        } catch (Exception e) {
            logger.error("解析GPT响应失败: {}", e.getMessage());
            throw new BusinessException("AI分析结果解析失败");
        }
    }
    
    /**
     * 使用高德地理编码获取坐标
     */
    private List<ContentImportResponse.ImportedPOI> geocodeLocations(List<Map<String, String>> locations) {
        List<ContentImportResponse.ImportedPOI> pois = new ArrayList<>();
        
        for (int i = 0; i < locations.size(); i++) {
            Map<String, String> location = locations.get(i);
            String name = location.get("name");
            String address = location.get("address");
            
            try {
                // 调用高德地理编码API
                Map<String, Object> geocodeResult = gaodeService.geocode(name, address);
                
                ContentImportResponse.ImportedPOI poi = new ContentImportResponse.ImportedPOI();
                poi.setName(name);
                poi.setLatitude((Double) geocodeResult.get("latitude"));
                poi.setLongitude((Double) geocodeResult.get("longitude"));
                poi.setAddress((String) geocodeResult.get("address"));
                poi.setDayNumber(Integer.parseInt(location.get("dayNumber")));
                poi.setOrderIndex(i);
                poi.setNotes(location.get("notes"));
                
                pois.add(poi);
            } catch (Exception e) {
                logger.warn("地理编码失败，地点: {}, 错误: {}", name, e.getMessage());
                // 如果地理编码失败，仍然添加地点，但坐标为null
                ContentImportResponse.ImportedPOI poi = new ContentImportResponse.ImportedPOI();
                poi.setName(name);
                poi.setLatitude(null);
                poi.setLongitude(null);
                poi.setAddress(address);
                poi.setDayNumber(Integer.parseInt(location.get("dayNumber")));
                poi.setOrderIndex(i);
                poi.setNotes(location.get("notes"));
                pois.add(poi);
            }
        }
        
        return pois;
    }
    
    /**
     * 为用户创建路线
     */
    @Transactional
    private TravelRoute createRouteForUser(Long userId, String url, List<ContentImportResponse.ImportedPOI> pois) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        TravelRoute route = new TravelRoute();
        route.setUser(user);
        route.setName("导入路线-" + System.currentTimeMillis());
        route.setDescription("从URL导入的路线");
        route.setStatus("draft");
        route.setIsOfficial(false);
        route.setSourceUrl(url);
        
        TravelRoute savedRoute = routeRepository.save(route);
        
        // 保存POI
        for (ContentImportResponse.ImportedPOI poiData : pois) {
            POI poi = new POI();
            poi.setRoute(savedRoute);
            poi.setName(poiData.getName());
            poi.setLatitude(poiData.getLatitude());
            poi.setLongitude(poiData.getLongitude());
            poi.setAddress(poiData.getAddress());
            poi.setDayNumber(poiData.getDayNumber());
            poi.setOrderIndex(poiData.getOrderIndex());
            poi.setNotes(poiData.getNotes());
            poiRepository.save(poi);
        }
        
        return savedRoute;
    }
    
    /**
     * 判断是否为内部路线UID
     */
    private boolean isInternalRouteUid(String input) {
        return input.matches("\\d+");
    }
    
    /**
     * 判断是否为URL
     */
    private boolean isUrl(String input) {
        return URL_PATTERN.matcher(input).matches();
    }
}
