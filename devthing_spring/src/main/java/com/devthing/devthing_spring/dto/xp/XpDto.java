package com.devthing.devthing_spring.dto.xp;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class XpDto {
    private int xp;
    private int level;
    private int requiredXpForNextLevel;
    private int currentLevelFloorXp;
    private boolean maxLevel;
    private String tierKey;
    private String tierTitle;
    private String tierIconKey;
    private String tierColorHex;
    private int tierMinLevel;
    private int tierMaxLevel;
    private String nextTierTitle;
}