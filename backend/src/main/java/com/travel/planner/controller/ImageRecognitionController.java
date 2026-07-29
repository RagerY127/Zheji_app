package com.travel.planner.controller;

import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.AttractionDTO;
import com.travel.planner.service.ImageRecognitionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/attractions")
public class ImageRecognitionController {

    @Autowired
    private ImageRecognitionService imageRecognitionService;

    /**
     * 通过图片识别景点
     * @param request 包含base64编码的图片数据
     * @return 识别到的景点列表
     */
    @PostMapping("/recognize")
    public ResponseEntity<ApiResponse<List<AttractionDTO>>> recognizeAttractions(@RequestBody Map<String, String> request) {
        try {
            String imageBase64 = request.get("image");
            if (imageBase64 == null || imageBase64.isEmpty()) {
                return ResponseEntity.ok(ApiResponse.error("图片数据不能为空"));
            }

            List<AttractionDTO> attractions = imageRecognitionService.recognizeAttractionsFromImage(imageBase64);
            return ResponseEntity.ok(ApiResponse.success(attractions));
        } catch (Exception e) {
            return ResponseEntity.ok(ApiResponse.error(e.getMessage()));
        }
    }
}
