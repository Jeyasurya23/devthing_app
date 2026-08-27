package com.devthing.devthing_spring.dto.user;

import com.devthing.devthing_spring.dto.achievement.AchievementDto;
import com.devthing.devthing_spring.enums.user.SubscriptionType;
import lombok.Builder;
import lombok.Data;

import java.util.List;

@Data
@Builder
public class UserResponse {
    private Long id;
    private String username;
    private String fullName;
    private String email;
    private String pendingEmail;
    private String description;
    private SubscriptionType subscriptionType;
    private Integer devAiUsed;
    private boolean verified;
    private boolean active;
    private Integer questions;
    private Integer answers;
    private Integer upvotes;
    private String memberSince;
    private List<String> techStacks;
    private List<String> pinnedBadges;
    private List<AchievementDto> achievements;
    private Integer level;
    private String tierTitle;
}