package com.devthing.devthing_spring.service.achievement;

import com.devthing.devthing_spring.config.AchievementRegistry;
import com.devthing.devthing_spring.dto.achievement.AchievementDto;
import com.devthing.devthing_spring.model.achievement.AchievementDefinition;
import com.devthing.devthing_spring.model.achievement.UserAchievement;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.achievement.UserAchievementRepo;
import com.devthing.devthing_spring.repo.question.AnswerRepo;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Service
public class AchievementService {

    @Autowired
    private UserAchievementRepo userAchievementRepo;

    @Autowired
    private QuestionRepo questionRepo;

    @Autowired
    private AnswerRepo answerRepo;

    public List<AchievementDefinition> checkAndUnlock(Users user, int questions, int answers, int upvotes, int devAiUsed,int level) {
        Set<String> alreadyUnlocked = userAchievementRepo.findByUserId(user.getId())
                .stream()
                .map(UserAchievement::getAchievementCode)
                .collect(Collectors.toSet());

        List<AchievementDefinition> newlyUnlocked = new java.util.ArrayList<>();

        for (AchievementDefinition def : AchievementRegistry.ALL) {
            if (alreadyUnlocked.contains(def.getCode())) continue;

            int progress = resolveProgress(def, questions, answers, upvotes, devAiUsed, level);
            if (progress >= def.getTarget()) {
                UserAchievement ua = new UserAchievement();
                ua.setUser(user);
                ua.setAchievementCode(def.getCode());
                ua.setUnlockedAt(LocalDateTime.now());
                userAchievementRepo.save(ua);
                newlyUnlocked.add(def);
            }
        }

        return newlyUnlocked;
    }

    public List<AchievementDto> getAllForUser(Users user, int questions, int answers, int upvotes, int devAiUsed, int level) {
        List<UserAchievement> unlockedRows = userAchievementRepo.findByUserId(user.getId());
        var unlockedMap = unlockedRows.stream()
                .collect(Collectors.toMap(UserAchievement::getAchievementCode, ua -> ua));

        return AchievementRegistry.ALL.stream()
                .map(def -> {
                    UserAchievement ua = unlockedMap.get(def.getCode());
                    boolean unlocked = ua != null;
                    int progress = resolveProgress(def, questions, answers, upvotes, devAiUsed, level);

                    return AchievementDto.builder()
                            .code(def.getCode())
                            .title(def.getTitle())
                            .description(def.getDescription())
                            .category(def.getCategory().name())
                            .progress(Math.min(progress, def.getTarget()))
                            .target(def.getTarget())
                            .unlocked(unlocked)
                            .rewardXp(def.getRewardXp())
                            .unlockedAt(unlocked ? ua.getUnlockedAt().toString() : null)
                            .build();
                })
                .toList();
    }

    private int resolveProgress(AchievementDefinition def, int questions, int answers, int upvotes, int devAiUsed , int level) {
        return switch (def.getCategory()) {
            case QUESTIONS -> questions;
            case ANSWERS -> answers;
            case UPVOTES -> upvotes;
            case DEVAI -> devAiUsed;
            case LEVELS -> level;
            case COMBO -> resolveCombo(def.getCode(), questions, answers, upvotes, devAiUsed);
        };
    }

    private int resolveCombo(String code, int questions, int answers, int upvotes, int devAiUsed) {
        boolean met = switch (code) {
            case "ALL_ROUNDER" -> questions >= 5 && answers >= 5;
            case "FULL_STACK_CONTRIBUTOR" -> questions >= 10 && answers >= 10 && upvotes >= 10;
            case "DEVTHING_OG" -> questions >= 5 && answers >= 5 && devAiUsed >= 5;
            default -> false;
        };
        return met ? 1 : 0;
    }
}