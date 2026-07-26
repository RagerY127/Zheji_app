package com.travel.planner.service;

import com.travel.planner.exception.BusinessException;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.Interaction;
import com.travel.planner.model.TravelJournal;
import com.travel.planner.repository.InteractionRepository;
import com.travel.planner.repository.TravelJournalRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class InteractionService {
    
    @Autowired
    private InteractionRepository interactionRepository;
    
    @Autowired
    private TravelJournalRepository journalRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private PointService pointService;
    
    @Transactional
    public void likeJournal(Long journalId, Long userId) {
        TravelJournal journal = journalRepository.findById(journalId)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "like")) {
            throw new BusinessException("已点赞");
        }
        
        Interaction interaction = new Interaction();
        interaction.setUser(userRepository.findById(userId).orElseThrow());
        interaction.setTargetType("journal");
        interaction.setTargetId(journalId);
        interaction.setInteractionType("like");
        interactionRepository.save(interaction);
        
        journal.setLikeCount(journal.getLikeCount() + 1);
        journalRepository.save(journal);
        
        // 给作者加积分
        pointService.addPoints(journal.getUser().getId(), 2, "游记被点赞", journalId);
    }
    
    @Transactional
    public void unlikeJournal(Long journalId, Long userId) {
        TravelJournal journal = journalRepository.findById(journalId)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (!interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "like")) {
            throw new BusinessException("未点赞");
        }
        
        interactionRepository.deleteByUserIdAndTargetIdAndInteractionType(userId, journalId, "like");
        
        journal.setLikeCount(Math.max(0, journal.getLikeCount() - 1));
        journalRepository.save(journal);
    }
    
    @Transactional
    public void collectJournal(Long journalId, Long userId) {
        TravelJournal journal = journalRepository.findById(journalId)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "collect")) {
            throw new BusinessException("已收藏");
        }
        
        Interaction interaction = new Interaction();
        interaction.setUser(userRepository.findById(userId).orElseThrow());
        interaction.setTargetType("journal");
        interaction.setTargetId(journalId);
        interaction.setInteractionType("collect");
        interactionRepository.save(interaction);
        
        journal.setCollectCount(journal.getCollectCount() + 1);
        journalRepository.save(journal);
        
        // 给作者加积分
        pointService.addPoints(journal.getUser().getId(), 5, "游记被收藏", journalId);
    }
    
    @Transactional
    public void uncollectJournal(Long journalId, Long userId) {
        TravelJournal journal = journalRepository.findById(journalId)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (!interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "collect")) {
            throw new BusinessException("未收藏");
        }
        
        interactionRepository.deleteByUserIdAndTargetIdAndInteractionType(userId, journalId, "collect");
        
        journal.setCollectCount(Math.max(0, journal.getCollectCount() - 1));
        journalRepository.save(journal);
    }
    
    public boolean hasLiked(Long journalId, Long userId) {
        return interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "like");
    }
    
    public boolean hasCollected(Long journalId, Long userId) {
        return interactionRepository.existsByUserIdAndTargetIdAndInteractionType(
                userId, journalId, "collect");
    }
}
