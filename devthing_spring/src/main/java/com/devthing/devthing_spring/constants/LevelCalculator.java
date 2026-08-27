package com.devthing.devthing_spring.constants;

public class LevelCalculator {

    private static final int MAX_LEVEL = 100;
    private static final double CURVE_COEFFICIENT = 39.03;
    private static final double CURVE_EXPONENT = 2.209;

    private static final int[] THRESHOLDS = buildThresholds();

    private static int[] buildThresholds() {
        int[] arr = new int[MAX_LEVEL];
        arr[0] = 0;
        for (int level = 2; level <= MAX_LEVEL; level++) {
            double raw = CURVE_COEFFICIENT * Math.pow(level - 1, CURVE_EXPONENT);
            arr[level - 1] = (int) (Math.round(raw / 10.0) * 10);
        }
        return arr;
    }

    public static int levelForXp(int xp) {
        for (int i = THRESHOLDS.length - 1; i >= 0; i--) {
            if (xp >= THRESHOLDS[i]) return i + 1;
        }
        return 1;
    }

    public static int currentLevelFloorXp(int level) {
        return THRESHOLDS[clampIndex(level)];
    }

    public static int requiredXpForNextLevel(int level) {
        if (level >= MAX_LEVEL) return THRESHOLDS[MAX_LEVEL - 1];
        return THRESHOLDS[level];
    }

    public static boolean isMaxLevel(int level) {
        return level >= MAX_LEVEL;
    }

    private static int clampIndex(int level) {
        return Math.max(0, Math.min(level - 1, THRESHOLDS.length - 1));
    }

    private LevelCalculator() {}
}