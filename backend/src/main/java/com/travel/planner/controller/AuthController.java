package com.travel.planner.controller;

import com.travel.planner.dto.request.LoginRequest;
import com.travel.planner.dto.request.RegisterRequest;
import com.travel.planner.dto.response.ApiResponse;
import com.travel.planner.dto.response.UserDTO;
import com.travel.planner.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.Map;

@RestController
@RequestMapping("/api/auth")
public class AuthController {
    
    @Autowired
    private AuthService authService;
    
    @PostMapping("/register")
    public ResponseEntity<ApiResponse<UserDTO>> register(@Valid @RequestBody RegisterRequest request) {
        UserDTO user = authService.register(request);
        return ResponseEntity.ok(ApiResponse.success("注册成功", user));
    }
    
    @PostMapping("/login")
    public ResponseEntity<ApiResponse<Map<String, Object>>> login(@Valid @RequestBody LoginRequest request) {
        String token = authService.login(request);
        UserDTO user = authService.getUserByEmail(request.getEmail());
        
        Map<String, Object> data = new HashMap<>();
        data.put("token", token);
        data.put("user", user);
        
        return ResponseEntity.ok(ApiResponse.success("登录成功", data));
    }
    
    @GetMapping("/profile")
    public ResponseEntity<ApiResponse<UserDTO>> getProfile(@RequestAttribute("userId") Long userId) {
        UserDTO user = authService.getUserById(userId);
        return ResponseEntity.ok(ApiResponse.success(user));
    }
}
