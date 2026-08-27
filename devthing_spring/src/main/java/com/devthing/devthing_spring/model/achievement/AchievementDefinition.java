package com.devthing.devthing_spring.model.achievement;

import com.devthing.devthing_spring.enums.achievement.AchievementCategory;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;

@Data
@Builder
@AllArgsConstructor
public class AchievementDefinition {
    private String code;
    private String title;
    private String description;
    private int target;
    private AchievementCategory category;
    private int rewardXp;
}