package com.travel.planner.service;

import com.travel.planner.dto.request.JournalCreateRequest;
import com.travel.planner.dto.request.JournalUpdateRequest;
import com.travel.planner.dto.response.JournalImageDTO;
import com.travel.planner.dto.response.TravelJournalDTO;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.JournalImage;
import com.travel.planner.model.TravelJournal;
import com.travel.planner.model.TravelRoute;
import com.travel.planner.model.User;
import com.travel.planner.repository.JournalImageRepository;
import com.travel.planner.repository.TravelJournalRepository;
import com.travel.planner.repository.TravelRouteRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class JournalService {
    
    @Autowired
    private TravelJournalRepository journalRepository;
    
    @Autowired
    private JournalImageRepository imageRepository;
    
    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private TravelRouteRepository routeRepository;
    
    public TravelJournalDTO createJournal(Long userId, JournalCreateRequest request) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));
        
        TravelJournal journal = new TravelJournal();
        journal.setUser(user);
        journal.setTitle(request.getTitle());
        journal.setContent(request.getContent());
        journal.setIsPublic(request.getIsPublic());
        journal.setStatus("draft");
        
        if (request.getRouteId() != null) {
            TravelRoute route = routeRepository.findById(request.getRouteId())
                    .orElseThrow(() -> new ResourceNotFoundException("路线不存在"));
            journal.setRoute(route);
        }
        
        if (request.getTags() != null && !request.getTags().isEmpty()) {
            journal.setTags(String.join(",", request.getTags()));
        }
        
        TravelJournal saved = journalRepository.save(journal);
        return convertToDTO(saved);
    }
    
    public TravelJournalDTO getJournalById(Long id) {
        TravelJournal journal = journalRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        return convertToDTO(journal);
    }
    
    public Page<TravelJournalDTO> getPublicJournals(Pageable pageable) {
        return journalRepository.findByIsPublicTrue(pageable)
                .map(this::convertToDTO);
    }
    
    public Page<TravelJournalDTO> getUserJournals(Long userId, Pageable pageable) {
        return journalRepository.findByUserId(userId, pageable)
                .map(this::convertToDTO);
    }
    
    public TravelJournalDTO updateJournal(Long id, Long userId, JournalUpdateRequest request) {
        TravelJournal journal = journalRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (!journal.getUser().getId().equals(userId)) {
            throw new RuntimeException("无权修改他人游记");
        }
        
        if (request.getTitle() != null) journal.setTitle(request.getTitle());
        if (request.getContent() != null) journal.setContent(request.getContent());
        if (request.getIsPublic() != null) journal.setIsPublic(request.getIsPublic());
        if (request.getTags() != null && !request.getTags().isEmpty()) {
            journal.setTags(String.join(",", request.getTags()));
        }
        
        TravelJournal saved = journalRepository.save(journal);
        return convertToDTO(saved);
    }
    
    public void deleteJournal(Long id, Long userId) {
        TravelJournal journal = journalRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (!journal.getUser().getId().equals(userId)) {
            throw new RuntimeException("无权删除他人游记");
        }
        
        journalRepository.delete(journal);
    }
    
    public TravelJournalDTO publishJournal(Long id, Long userId) {
        TravelJournal journal = journalRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("游记不存在"));
        
        if (!journal.getUser().getId().equals(userId)) {
            throw new RuntimeException("无权发布他人游记");
        }
        
        journal.setStatus("published");
        TravelJournal saved = journalRepository.save(journal);
        return convertToDTO(saved);
    }
    
    private TravelJournalDTO convertToDTO(TravelJournal journal) {
        TravelJournalDTO dto = new TravelJournalDTO();
        dto.setId(journal.getId());
        dto.setRouteId(journal.getRoute() != null ? journal.getRoute().getId() : null);
        dto.setUserId(journal.getUser().getId());
        dto.setUserNickname(journal.getUser().getNickname());
        dto.setTitle(journal.getTitle());
        dto.setContent(journal.getContent());
        dto.setIsPublic(journal.getIsPublic());
        dto.setLikeCount(journal.getLikeCount());
        dto.setCollectCount(journal.getCollectCount());
        dto.setStatus(journal.getStatus());
        dto.setCreatedAt(journal.getCreatedAt());
        dto.setUpdatedAt(journal.getUpdatedAt());
        
        if (journal.getTags() != null && !journal.getTags().isEmpty()) {
            dto.setTags(Arrays.asList(journal.getTags().split(",")));
        }
        
        List<JournalImage> images = imageRepository.findByJournalIdOrderByOrderIndexAsc(journal.getId());
        dto.setImages(images.stream().map(this::convertImageToDTO).collect(Collectors.toList()));
        
        return dto;
    }
    
    private JournalImageDTO convertImageToDTO(JournalImage image) {
        JournalImageDTO dto = new JournalImageDTO();
        dto.setId(image.getId());
        dto.setJournalId(image.getJournal().getId());
        dto.setPoiId(image.getPoi() != null ? image.getPoi().getId() : null);
        dto.setImageUrl(image.getImageUrl());
        dto.setDescription(image.getDescription());
        dto.setOrderIndex(image.getOrderIndex());
        return dto;
    }
}
