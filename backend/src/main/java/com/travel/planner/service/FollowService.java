package com.travel.planner.service;

import com.travel.planner.dto.response.FollowDTO;
import com.travel.planner.exception.BusinessException;
import com.travel.planner.exception.ResourceNotFoundException;
import com.travel.planner.model.Follow;
import com.travel.planner.model.User;
import com.travel.planner.repository.FollowRepository;
import com.travel.planner.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
public class FollowService {

    @Autowired
    private FollowRepository followRepository;

    @Autowired
    private UserRepository userRepository;

    @Transactional
    public FollowDTO followUser(Long followerId, Long followingId) {
        if (followerId.equals(followingId)) {
            throw new BusinessException("不能关注自己");
        }

        User follower = userRepository.findById(followerId)
                .orElseThrow(() -> new ResourceNotFoundException("用户不存在"));

        User following = userRepository.findById(followingId)
                .orElseThrow(() -> new ResourceNotFoundException("被关注用户不存在"));

        if (followRepository.existsByFollowerIdAndFollowingId(followerId, followingId)) {
            throw new BusinessException("已经关注该用户");
        }

        Follow follow = new Follow();
        follow.setFollower(follower);
        follow.setFollowing(following);

        Follow saved = followRepository.save(follow);
        return convertToDTO(saved);
    }

    @Transactional
    public void unfollowUser(Long followerId, Long followingId) {
        if (!followRepository.existsByFollowerIdAndFollowingId(followerId, followingId)) {
            throw new BusinessException("未关注该用户");
        }

        followRepository.deleteByFollowerIdAndFollowingId(followerId, followingId);
    }

    @Transactional(readOnly = true)
    public List<FollowDTO> getFollowers(Long userId) {
        return followRepository.findByFollowingId(userId).stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    @Transactional(readOnly = true)
    public List<FollowDTO> getFollowing(Long userId) {
        return followRepository.findByFollowerId(userId).stream()
                .map(this::convertToDTO)
                .collect(Collectors.toList());
    }

    public boolean isFollowing(Long followerId, Long followingId) {
        return followRepository.existsByFollowerIdAndFollowingId(followerId, followingId);
    }

    public long getFollowerCount(Long userId) {
        return followRepository.countByFollowingId(userId);
    }

    public long getFollowingCount(Long userId) {
        return followRepository.countByFollowerId(userId);
    }

    private FollowDTO convertToDTO(Follow follow) {
        FollowDTO dto = new FollowDTO();
        dto.setId(follow.getId());
        dto.setFollowerId(follow.getFollower().getId());
        dto.setFollowerNickname(follow.getFollower().getNickname());
        dto.setFollowerAvatar(follow.getFollower().getAvatar());
        dto.setFollowingId(follow.getFollowing().getId());
        dto.setFollowingNickname(follow.getFollowing().getNickname());
        dto.setFollowingAvatar(follow.getFollowing().getAvatar());
        dto.setCreatedAt(follow.getCreatedAt());
        return dto;
    }
}
