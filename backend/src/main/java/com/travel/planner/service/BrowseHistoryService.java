package com.travel.planner.service;

import com.travel.planner.dto.request.BrowseRecordRequest;
import com.travel.planner.dto.response.BrowseHistoryDTO;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.POI;
import com.travel.planner.model.TravelJournal;
import com.travel.planner.model.TravelRoute;
import com.travel.planner.model.User;
import com.travel.planner.model.UserBrowseHistory;
import com.travel.planner.repository.POIRepository;
import com.travel.planner.repository.TravelJournalRepository;
import com.travel.planner.repository.TravelRouteRepository;
import com.travel.planner.repository.UserBrowseHistoryRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.stream.Collectors;

@Service
public class BrowseHistoryService {

    @Autowired
    private UserBrowseHistoryRepository browseHistoryRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private TravelJournalRepository journalRepository;

    @Autowired
    private POIRepository poiRepository;

    @Autowired
    private TravelRouteRepository routeRepository;

    @Transactional
    public void recordBrowse(Long userId, String targetType, Long targetId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));

        UserBrowseHistory history = new UserBrowseHistory();
        history.setUser(user);
        history.setTargetType(targetType);
        history.setTargetId(targetId);

        browseHistoryRepository.save(history);
    }

    public Page<BrowseHistoryDTO> getBrowseHistory(Long userId, Pageable pageable) {
        return browseHistoryRepository.findByUserIdOrderByBrowsedAtDesc(userId, pageable)
                .map(this::convertToDTO);
    }

    @Transactional
    public void deleteHistory(Long historyId, Long userId) {
        UserBrowseHistory history = browseHistoryRepository.findById(historyId)
                .orElseThrow(() -> new ResourceNotFoundException("浏览记录不存在"));

        if (!history.getUser().getId().equals(userId)) {
            throw new RuntimeException("无权删除他人的浏览记录");
        }

        browseHistoryRepository.delete(history);
    }

    @Transactional
    public void clearHistory(Long userId) {
        browseHistoryRepository.deleteByUserId(userId);
    }

    private BrowseHistoryDTO convertToDTO(UserBrowseHistory history) {
        BrowseHistoryDTO dto = new BrowseHistoryDTO();
        dto.setId(history.getId());
        dto.setUserId(history.getUser().getId());
        dto.setTargetType(history.getTargetType());
        dto.setTargetId(history.getTargetId());
        dto.setBrowsedAt(history.getBrowsedAt());
        dto.setTargetName(getTargetName(history.getTargetType(), history.getTargetId()));
        return dto;
    }

    private String getTargetName(String targetType, Long targetId) {
        try {
            switch (targetType) {
                case "journal":
                    TravelJournal journal = journalRepository.findById(targetId).orElse(null);
                    return journal != null ? journal.getTitle() : "未知游记";
                case "poi":
                    POI poi = poiRepository.findById(targetId).orElse(null);
                    return poi != null ? poi.getName() : "未知地点";
                case "route":
                    TravelRoute route = routeRepository.findById(targetId).orElse(null);
                    return route != null ? route.getName() : "未知路线";
                default:
                    return "未知目标";
            }
        } catch (Exception e) {
            return "未知目标";
        }
    }
}
