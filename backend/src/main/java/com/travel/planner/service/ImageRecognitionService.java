package com.travel.planner.service;

import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.travel.planner.dto.response.AttractionDTO;
import com.travel.planner.exception.BusinessException;
import com.travel.planner.model.Attraction;
import com.travel.planner.repository.AttractionRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.reactive.function.client.WebClient;

import java.math.BigDecimal;
import java.math.BigDecimal;
import java.util.*;

@Service
public class ImageRecognitionService {

    private static final Logger logger = LoggerFactory.getLogger(ImageRecognitionService.class);

    @Value("${azure.openai.endpoint}")
    private String azureOpenAiEndpoint;

    @Value("${azure.openai.api-key}")
    private String azureOpenAiApiKey;

    @Value("${azure.openai.deployment-name}")
    private String azureOpenAiDeploymentName;

    @Value("${azure.openai.api-version}")
    private String azureOpenAiApiVersion;

    @Autowired
    private AttractionRepository attractionRepository;

    @Autowired
    private GaodeService gaodeService;

    private final WebClient webClient;
    private final ObjectMapper objectMapper;

    public ImageRecognitionService(WebClient.Builder webClientBuilder, ObjectMapper objectMapper) {
        this.webClient = webClientBuilder.build();
        this.objectMapper = objectMapper;
    }

    /**
     * 识别图片中的景点并返回匹配的景点信息
     * @param imageBase64 图片的base64编码
     * @return 识别到的景点列表
     */
    public List<AttractionDTO> recognizeAttractionsFromImage(String imageBase64) {
        try {
            // 1. 调用 Azure OpenAI 识别图片中的景点
            String gptResponse = callAzureOpenAIForImage(imageBase64);

            // 2. 解析 GPT 响应，获取景点名称
            List<String> attractionNames = parseAttractionNames(gptResponse);

            if (attractionNames.isEmpty()) {
                throw new BusinessException("未能识别出景点信息");
            }

            // 3. 在数据库中搜索匹配的景点
            List<AttractionDTO> results = new ArrayList<>();
            for (String name : attractionNames) {
                List<Attraction> matched = attractionRepository.findByNameContaining(name);
                if (!matched.isEmpty()) {
                    results.add(convertToDTO(matched.get(0)));
                } else {
                    // 如果数据库中没有，尝试通过高德地理编码获取坐标
                    AttractionDTO newAttraction = createAttractionFromName(name);
                    if (newAttraction != null) {
                        results.add(newAttraction);
                    }
                }
            }

            return results;
        } catch (BusinessException e) {
            throw e;
        } catch (Exception e) {
            logger.error("图片识别失败: {}", e.getMessage());
            throw new BusinessException("图片识别失败，请稍后重试");
        }
    }

    /**
     * 调用 Azure OpenAI 进行图片识别
     */
    private String callAzureOpenAIForImage(String imageBase64) {
        try {
            Map<String, Object> message = new HashMap<>();
            message.put("role", "user");

            List<Map<String, Object>> content = new ArrayList<>();

            Map<String, Object> textContent = new HashMap<>();
            textContent.put("type", "text");
            textContent.put("text", "请识别这张图片中的景点/地标建筑名称。只返回景点名称，用逗号分隔，不要其他说明文字。如果无法识别，返回'无法识别'。");
            content.add(textContent);

            Map<String, Object> imageContent = new HashMap<>();
            imageContent.put("type", "image_url");
            Map<String, String> imageUrl = new HashMap<>();
            imageUrl.put("url", "data:image/jpeg;base64," + imageBase64);
            imageContent.put("image_url", imageUrl);
            content.add(imageContent);

            message.put("content", content);

            Map<String, Object> requestBody = new HashMap<>();
            requestBody.put("messages", List.of(message));
            requestBody.put("temperature", 0.3);
            requestBody.put("max_tokens", 200);

            String requestJson = objectMapper.writeValueAsString(requestBody);

            String response = webClient.post()
                    .uri(azureOpenAiEndpoint + "openai/deployments/" + azureOpenAiDeploymentName + "/chat/completions?api-version=" + azureOpenAiApiVersion)
                    .header("api-key", azureOpenAiApiKey)
                    .header("Content-Type", "application/json")
                    .bodyValue(requestJson)
                    .retrieve()
                    .bodyToMono(String.class)
                    .block();

            JsonNode jsonNode = objectMapper.readTree(response);
            return jsonNode.get("choices").get(0).get("message").get("content").asText();
        } catch (Exception e) {
            logger.error("调用 Azure OpenAI 图片识别失败: {}", e.getMessage());
            throw new BusinessException("AI 识别服务暂时不可用");
        }
    }

    /**
     * 解析 GPT 响应中的景点名称
     */
    private List<String> parseAttractionNames(String response) {
        List<String> names = new ArrayList<>();
        response = response.trim();

        if (response.contains("无法识别")) {
            return names;
        }

        // 按逗号或换行符分割
        String[] parts = response.split("[,，\\n]");
        for (String part : parts) {
            String name = part.trim();
            if (!name.isEmpty() && name.length() > 1) {
                names.add(name);
            }
        }

        return names;
    }

    /**
     * 通过景点名称创建景点对象（使用高德地理编码）
     */
    private AttractionDTO createAttractionFromName(String name) {
        try {
            Map<String, Object> geocodeResult = gaodeService.geocode(name, null);
            Double latitude = (Double) geocodeResult.get("latitude");
            Double longitude = (Double) geocodeResult.get("longitude");

            if (latitude == null || longitude == null) {
                return null;
            }

            AttractionDTO dto = new AttractionDTO();
            dto.setName(name);
            dto.setLatitude(BigDecimal.valueOf(latitude));
            dto.setLongitude(BigDecimal.valueOf(longitude));
            dto.setAddress((String) geocodeResult.get("address"));
            dto.setCategory("景点");
            dto.setCountry("中国");
            dto.setCity("未知");
            dto.setDistrict("未知");
            dto.setProvince("未知");

            return dto;
        } catch (Exception e) {
            logger.warn("通过名称创建景点失败: {}", e.getMessage());
            return null;
        }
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
