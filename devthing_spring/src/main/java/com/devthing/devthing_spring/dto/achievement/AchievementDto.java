package com.devthing.devthing_spring.dto.achievement;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class AchievementDto {
    private String code;
    private String title;
    private String description;
    private String category;
    private int progress;
    private int target;
    private boolean unlocked;
    private int rewardXp;
    private String unlockedAt;
}