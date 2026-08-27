package com.devthing.devthing_spring.config;

import com.devthing.devthing_spring.model.level.LevelTier;

import java.util.List;

public class LevelTierRegistry {

    public static final List<LevelTier> ALL = List.of(
            tier("BEGINNER",        "Beginner",        "eco",           "#22C55E", 1, 5),
            tier("EXPLORER",        "Explorer",        "explore",       "#3B82F6", 6, 10),
            tier("DEVELOPER",       "Developer",       "code",          "#8B5CF6", 11, 20),
            tier("CONTRIBUTOR",     "Contributor",     "rocket",        "#14B8A6", 21, 30),
            tier("EXPERT",          "Expert",          "stars",         "#F59E0B", 31, 40),
            tier("SENIOR",          "Senior",          "local_fire",    "#F97316", 41, 50),
            tier("ARCHITECT",       "Architect",       "diamond",       "#6366F1", 51, 60),
            tier("ELITE",           "Elite",           "trophy",        "#EAB308", 61, 70),
            tier("LEGEND",          "Legend",          "military_tech", "#EF4444", 71, 80),
            tier("MYTHIC",          "Mythic",          "auto_awesome",  "#A855F7", 81, 90),
            tier("DEVTHING_MASTER", "DevThing Master", "bolt",          "#6EE7B7", 91, 100)
    );

    public static LevelTier forLevel(int level) {
        return ALL.stream()
                .filter(t -> level >= t.getMinLevel() && level <= t.getMaxLevel())
                .findFirst()
                .orElse(ALL.get(ALL.size() - 1));
    }

    public static LevelTier next(LevelTier current) {
        if (current.getMaxLevel() >= 100) return null;
        return forLevel(current.getMaxLevel() + 1);
    }

    private static LevelTier tier(String key, String title, String iconKey, String colorHex, int min, int max) {
        return LevelTier.builder()
                .key(key).title(title).iconKey(iconKey).colorHex(colorHex)
                .minLevel(min).maxLevel(max)
                .build();
    }

    private LevelTierRegistry() {}
}