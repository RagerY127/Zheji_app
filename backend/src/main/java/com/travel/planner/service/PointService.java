package com.travel.planner.service;

import com.travel.planner.dto.request.PointExchangeRequest;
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

import java.util.List;
import java.util.stream.Collectors;

@Service
public class PointService {

    @Autowired
    private PointTransactionRepository transactionRepository;

    @Autowired
    private UserRepository userRepository;

    public int getUserPoints(Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        return user.getPoints();
    }

    public Page<PointTransactionDTO> getTransactionHistory(Long userId, Pageable pageable) {
        return transactionRepository.findByUserIdOrderByCreatedAtDesc(userId, pageable)
                .map(this::convertToDTO);
    }

    @Transactional
    public PointTransactionDTO exchangePoints(Long userId, PointExchangeRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));

        int currentPoints = user.getPoints();
        if (currentPoints < request.getCost()) {
            throw new BusinessException("积分不足");
        }

        // 扣除积分
        int newBalance = currentPoints - request.getCost();
        user.setPoints(newBalance);
        userRepository.save(user);

        // 记录交易
        PointTransaction transaction = new PointTransaction();
        transaction.setUser(user);
        transaction.setAmount(-request.getCost());
        transaction.setReason("商城兑换：" + request.getItem());
        transaction.setBalanceAfter(newBalance);

        PointTransaction saved = transactionRepository.save(transaction);
        return convertToDTO(saved);
    }

    @Transactional
    public PointTransactionDTO addPoints(Long userId, int amount, String reason, Long relatedId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));

        int currentPoints = user.getPoints();
        int newBalance = currentPoints + amount;
        user.setPoints(newBalance);
        userRepository.save(user);

        PointTransaction transaction = new PointTransaction();
        transaction.setUser(user);
        transaction.setAmount(amount);
        transaction.setReason(reason);
        transaction.setRelatedId(relatedId);
        transaction.setBalanceAfter(newBalance);

        PointTransaction saved = transactionRepository.save(transaction);
        return convertToDTO(saved);
    }

    private PointTransactionDTO convertToDTO(PointTransaction transaction) {
        PointTransactionDTO dto = new PointTransactionDTO();
        dto.setId(transaction.getId());
        dto.setUserId(transaction.getUser().getId());
        dto.setAmount(transaction.getAmount());
        dto.setReason(transaction.getReason());
        dto.setRelatedId(transaction.getRelatedId());
        dto.setBalanceAfter(transaction.getBalanceAfter());
        dto.setCreatedAt(transaction.getCreatedAt());
        return dto;
    }
}
