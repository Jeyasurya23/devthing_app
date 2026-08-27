package com.devthing.devthing_spring.model.level;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class LevelTier {
    private String key;
    private String title;
    private String iconKey;
    private String colorHex;
    private int minLevel;
    private int maxLevel;
}