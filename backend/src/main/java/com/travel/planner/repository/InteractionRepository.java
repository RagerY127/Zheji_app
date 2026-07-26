package com.travel.planner.repository;

import com.travel.planner.model.Interaction;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface InteractionRepository extends JpaRepository<Interaction, Long> {
    List<Interaction> findByUserId(Long userId);
    List<Interaction> findByUserIdAndTargetType(Long userId, String targetType);
    Optional<Interaction> findByUserIdAndTargetIdAndInteractionType(Long userId, Long targetId, String interactionType);
    boolean existsByUserIdAndTargetIdAndInteractionType(Long userId, Long targetId, String interactionType);
    void deleteByUserIdAndTargetIdAndInteractionType(Long userId, Long targetId, String interactionType);
}
