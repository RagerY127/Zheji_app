package com.travel.planner.service;

import com.travel.planner.dto.response.PointTransactionDTO;
import com.travel.planner.exception.BusinessException;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.PointTransaction;
import com.travel.planner.model.User;
import com.travel.planner.repository.PointTransactionRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PointService {
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private PointTransactionRepository transactionRepository;
    
    @Transactional
    public void addPoints(Long userId, int amount, String reason, Long relatedId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        int newBalance = user.getPoints() + amount;
        if (newBalance < 0) {
            throw new BusinessException("积分不足");
        }
        
        user.setPoints(newBalance);
        userRepository.save(user);
        
        PointTransaction tx = new PointTransaction();
        tx.setUser(user);
        tx.setAmount(amount);
        tx.setReason(reason);
        tx.setRelatedId(relatedId);
        tx.setBalanceAfter(newBalance);
        transactionRepository.save(tx);
    }
    
    public Integer getUserPoints(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        return user.getPoints();
    }
    
    public Page<PointTransactionDTO> getTransactionHistory(Long userId, Pageable pageable) {
        return transactionRepository.findByUserIdOrderByCreatedAtDesc(userId, pageable)
                .map(this::convertToDTO);
    }
    
    @Transactional
    public boolean exchangePoints(Long userId, int cost, String item) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        if (user.getPoints() < cost) {
            throw new BusinessException("积分不足");
        }
        
        addPoints(userId, -cost, "商城兑换: " + item, null);
        return true;
    }
    
    @Transactional
    public void dailyCheckin(Long userId) {
        addPoints(userId, 5, "每日签到", null);
    }
    
    private PointTransactionDTO convertToDTO(PointTransaction tx) {
        PointTransactionDTO dto = new PointTransactionDTO();
        dto.setId(tx.getId());
        dto.setUserId(tx.getUser().getId());
        dto.setAmount(tx.getAmount());
        dto.setReason(tx.getReason());
        dto.setRelatedId(tx.getRelatedId());
        dto.setBalanceAfter(tx.getBalanceAfter());
        dto.setCreatedAt(tx.getCreatedAt());
        return dto;
    }
}
