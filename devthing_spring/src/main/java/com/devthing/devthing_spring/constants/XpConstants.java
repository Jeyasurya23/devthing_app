package com.devthing.devthing_spring.constants;

public class XpConstants {

    // Base actions — deliberately small
    public static final int XP_PER_QUESTION = 3;
    public static final int XP_PER_ANSWER = 2;
    public static final int XP_PER_UPVOTE_RECEIVED = 1;
    public static final int XP_PER_DEVAI_USE = 1;

    // Achievement bonuses — small flat top-ups, never the main driver
    public static final int ACH_TIER_1 = 5;
    public static final int ACH_TIER_2 = 10;
    public static final int ACH_TIER_3 = 15;
    public static final int ACH_TIER_4 = 25;
    public static final int ACH_TIER_5 = 40;
    public static final int ACH_COMBO = 20;

    private XpConstants() {}
}