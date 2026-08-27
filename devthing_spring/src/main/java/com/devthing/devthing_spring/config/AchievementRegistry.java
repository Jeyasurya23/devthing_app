package com.devthing.devthing_spring.config;

import com.devthing.devthing_spring.constants.XpConstants;
import com.devthing.devthing_spring.enums.achievement.AchievementCategory;
import com.devthing.devthing_spring.model.achievement.AchievementDefinition;

import java.util.List;

import static com.devthing.devthing_spring.enums.achievement.AchievementCategory.*;

public class AchievementRegistry {

    public static final List<AchievementDefinition> ALL = List.of(

            // ── Questions ──
            def("FIRST_QUESTION", "First Question", "Ask your first question.", 1, QUESTIONS, XpConstants.ACH_TIER_1),
            def("QUESTION_HUNTER", "Question Hunter", "Ask 5 questions.", 5, QUESTIONS, XpConstants.ACH_TIER_1),
            def("CURIOUS_MIND", "Curious Mind", "Ask 10 questions.", 10, QUESTIONS, XpConstants.ACH_TIER_2),
            def("QUESTION_MACHINE", "Question Machine", "Ask 25 questions.", 25, QUESTIONS, XpConstants.ACH_TIER_3),
            def("DEEP_THINKER", "Deep Thinker", "Ask 50 questions.", 50, QUESTIONS, XpConstants.ACH_TIER_4),
            def("QUESTION_MASTER", "Question Master", "Ask 100 questions.", 100, QUESTIONS, XpConstants.ACH_TIER_5),
            def("KNOWLEDGE_SEEKER", "Knowledge Seeker", "Ask 250 questions.", 250, QUESTIONS, XpConstants.ACH_TIER_5),
            def("QUESTION_LEGEND", "Question Legend", "Ask 500 questions.", 500, QUESTIONS, XpConstants.ACH_TIER_5),
            def("QUESTION_GOD", "Question God", "Ask 1000 questions.", 1000, QUESTIONS, XpConstants.ACH_TIER_5),

            // ── Answers ──
            def("FIRST_ANSWER", "First Answer", "Post your first answer.", 1, ANSWERS, XpConstants.ACH_TIER_1),
            def("HELPER", "Helper", "Post 5 answers.", 5, ANSWERS, XpConstants.ACH_TIER_1),
            def("PROBLEM_SOLVER", "Problem Solver", "Post 10 answers.", 10, ANSWERS, XpConstants.ACH_TIER_2),
            def("HELPFUL_DEVELOPER", "Helpful Developer", "Post 25 answers.", 25, ANSWERS, XpConstants.ACH_TIER_3),
            def("GO_TO_EXPERT", "Go-To Expert", "Post 50 answers.", 50, ANSWERS, XpConstants.ACH_TIER_4),
            def("COMMUNITY_PILLAR", "Community Pillar", "Post 100 answers.", 100, ANSWERS, XpConstants.ACH_TIER_5),
            def("MENTOR", "Mentor", "Post 250 answers.", 250, ANSWERS, XpConstants.ACH_TIER_5),
            def("TECHNICAL_GURU", "Technical Guru", "Post 500 answers.", 500, ANSWERS, XpConstants.ACH_TIER_5),
            def("ANSWER_LEGEND", "Answer Legend", "Post 1000 answers.", 1000, ANSWERS, XpConstants.ACH_TIER_5),

            // ── Upvotes ──
            def("FIRST_UPVOTE", "First Upvote", "Receive your first upvote.", 1, UPVOTES, XpConstants.ACH_TIER_1),
            def("RISING_STAR", "Rising Star", "Receive 10 upvotes.", 10, UPVOTES, XpConstants.ACH_TIER_2),
            def("APPRECIATED", "Appreciated", "Receive 25 upvotes.", 25, UPVOTES, XpConstants.ACH_TIER_2),
            def("CROWD_FAVOURITE", "Crowd Favourite", "Receive 50 upvotes.", 50, UPVOTES, XpConstants.ACH_TIER_3),
            def("POPULAR_DEVELOPER", "Popular Developer", "Receive 100 upvotes.", 100, UPVOTES, XpConstants.ACH_TIER_4),
            def("COMMUNITY_VOICE", "Community Voice", "Receive 250 upvotes.", 250, UPVOTES, XpConstants.ACH_TIER_5),
            def("LEGEND", "Legend", "Receive 500 upvotes.", 500, UPVOTES, XpConstants.ACH_TIER_5),
            def("HALL_OF_FAME", "Hall of Fame", "Receive 1000 upvotes.", 1000, UPVOTES, XpConstants.ACH_TIER_5),
            def("DEVTHING_ICON", "DevThing Icon", "Receive 2500 upvotes.", 2500, UPVOTES, XpConstants.ACH_TIER_5),
            def("GOAT", "GOAT", "Receive 5000 upvotes.", 5000, UPVOTES, XpConstants.ACH_TIER_5),

            // ── DevAI ──
            def("AI_CURIOUS", "AI Curious", "Use DevAI for the first time.", 1, DEVAI, XpConstants.ACH_TIER_1),
            def("AI_EXPLORER", "AI Explorer", "Use DevAI 10 times.", 10, DEVAI, XpConstants.ACH_TIER_2),
            def("AI_ENTHUSIAST", "AI Enthusiast", "Use DevAI 25 times.", 25, DEVAI, XpConstants.ACH_TIER_3),
            def("AI_POWER_USER", "AI Power User", "Use DevAI 50 times.", 50, DEVAI, XpConstants.ACH_TIER_4),
            def("AI_NATIVE", "AI Native", "Use DevAI 100 times.", 100, DEVAI, XpConstants.ACH_TIER_5),
            def("AI_ARCHITECT", "AI Architect", "Use DevAI 250 times.", 250, DEVAI, XpConstants.ACH_TIER_5),
            def("AI_WIZARD", "AI Wizard", "Use DevAI 500 times.", 500, DEVAI, XpConstants.ACH_TIER_5),
            def("AI_MASTER", "AI Master", "Use DevAI 1000 times.", 1000, DEVAI, XpConstants.ACH_TIER_5),

            // ── Levels ──
            def("LEVEL_5", "Level 5", "Reach Level 5.", 5, LEVELS, XpConstants.ACH_TIER_1),
            def("LEVEL_10", "Level 10", "Reach Level 10.", 10, LEVELS, XpConstants.ACH_TIER_2),
            def("LEVEL_20", "Level 20", "Reach Level 20.", 20, LEVELS, XpConstants.ACH_TIER_3),
            def("LEVEL_30", "Level 30", "Reach Level 30.", 30, LEVELS, XpConstants.ACH_TIER_3),
            def("LEVEL_40", "Level 40", "Reach Level 40.", 40, LEVELS, XpConstants.ACH_TIER_4),
            def("LEVEL_50", "Level 50", "Reach Level 50.", 50, LEVELS, XpConstants.ACH_TIER_4),
            def("LEVEL_60", "Level 60", "Reach Level 60.", 60, LEVELS, XpConstants.ACH_TIER_5),
            def("LEVEL_70", "Level 70", "Reach Level 70.", 70, LEVELS, XpConstants.ACH_TIER_5),
            def("LEVEL_80", "Level 80", "Reach Level 80.", 80, LEVELS, XpConstants.ACH_TIER_5),
            def("LEVEL_90", "Level 90", "Reach Level 90.", 90, LEVELS, XpConstants.ACH_TIER_5),
            def("LEVEL_100", "DevThing Master", "Reach the maximum level.", 100, LEVELS, XpConstants.ACH_TIER_5),

            // ── Combo (checked separately) ──
            def("ALL_ROUNDER", "All-Rounder", "Ask 5 questions and post 5 answers.", 1, COMBO, XpConstants.ACH_COMBO),
            def("FULL_STACK_CONTRIBUTOR", "Full Stack Contributor", "Ask 10 questions, post 10 answers, get 10 upvotes.", 1, COMBO, XpConstants.ACH_TIER_4),
            def("DEVTHING_OG", "DevThing OG", "Ask 5 questions, post 5 answers and use DevAI 5 times.", 1, COMBO, XpConstants.ACH_TIER_3)
    );

    private static AchievementDefinition def(String code, String title, String desc, int target,
                                             AchievementCategory cat, int reward) {
        return AchievementDefinition.builder()
                .code(code).title(title).description(desc)
                .target(target).category(cat).rewardXp(reward)
                .build();
    }

    private AchievementRegistry() {}
}