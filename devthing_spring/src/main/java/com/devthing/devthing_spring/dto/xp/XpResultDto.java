package com.devthing.devthing_spring.dto.xp;

import lombok.Builder;
import lombok.Data;

import java.util.List;

@Data
@Builder
public class XpResultDto {
    private int xp;
    private int level;
    private boolean leveledUp;
    private int xpGained;
    private int requiredXpForNextLevel;
    private List<String> newlyUnlockedAchievements;
}