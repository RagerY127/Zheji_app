package com.travel.planner.dto.response;

import lombok.Data;

import java.time.LocalDateTime;

@Data
public class PointTransactionDTO {
    private Long id;
    private Long userId;
    private Integer amount;
    private String reason;
    private Long relatedId;
    private Integer balanceAfter;
    private LocalDateTime createdAt;
}
