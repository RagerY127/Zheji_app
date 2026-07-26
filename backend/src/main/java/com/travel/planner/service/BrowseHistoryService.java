package com.travel.planner.service;

import com.travel.planner.dto.response.BrowseHistoryDTO;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.User;
import com.travel.planner.model.UserBrowseHistory;
import com.travel.planner.repository.UserBrowseHistoryRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

@Service
public class BrowseHistoryService {
    
    @Autowired
    private UserBrowseHistoryRepository historyRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    public void recordBrowse(Long userId, String targetType, Long targetId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        UserBrowseHistory history = new UserBrowseHistory();
        history.setUser(user);
        history.setTargetType(targetType);
        history.setTargetId(targetId);
        historyRepository.save(history);
    }
    
    public Page<BrowseHistoryDTO> getBrowseHistory(Long userId, Pageable pageable) {
        return historyRepository.findByUserIdOrderByBrowsedAtDesc(userId, pageable)
                .map(this::convertToDTO);
    }
    
    public void deleteHistory(Long id, Long userId) {
        UserBrowseHistory history = historyRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("记录不存在"));
        
        if (!history.getUser().getId().equals(userId)) {
            throw new RuntimeException("无权删除他人记录");
        }
        
        historyRepository.delete(history);
    }
    
    public void clearHistory(Long userId) {
        historyRepository.deleteByUserId(userId);
    }
    
    private BrowseHistoryDTO convertToDTO(UserBrowseHistory history) {
        BrowseHistoryDTO dto = new BrowseHistoryDTO();
        dto.setId(history.getId());
        dto.setUserId(history.getUser().getId());
        dto.setTargetType(history.getTargetType());
        dto.setTargetId(history.getTargetId());
        dto.setBrowsedAt(history.getBrowsedAt());
        return dto;
    }
}
