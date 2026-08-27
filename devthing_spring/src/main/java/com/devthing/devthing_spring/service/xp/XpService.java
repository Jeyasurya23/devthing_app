package com.devthing.devthing_spring.service.xp;

import com.devthing.devthing_spring.constants.LevelCalculator;
import com.devthing.devthing_spring.dto.xp.XpResultDto;
import com.devthing.devthing_spring.model.achievement.AchievementDefinition;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.question.AnswerRepo;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import com.devthing.devthing_spring.repo.user.UserRepo;
import com.devthing.devthing_spring.service.achievement.AchievementService;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class XpService {

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private QuestionRepo questionRepo;

    @Autowired
    private AnswerRepo answerRepo;

    @Autowired
    private AchievementService achievementService;

    @Transactional
    public XpResultDto awardXp(Long userId, int baseXpDelta) {
        Users user = userRepo.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        int xpBefore = user.getXp() == null ? 0 : user.getXp();
        int levelBefore = user.getLevel() == null ? 1 : user.getLevel();

        int questions = (int) questionRepo.countByUserId(userId);
        int answers = (int) answerRepo.countByUserId(userId);
        long answerUpvotes = answerRepo.sumUpvotesByUserId(userId);
        long questionUpvotes = questionRepo.sumVotesByUserId(userId);
        int upvotes = (int) (answerUpvotes + questionUpvotes);
        int devAiUsed = user.getDevAiUsed() == null ? 0 : user.getDevAiUsed();
        int level = user.getLevel();

        List<AchievementDefinition> newlyUnlocked =
                achievementService.checkAndUnlock(user, questions, answers, upvotes, devAiUsed, level);

        int bonusXp = newlyUnlocked.stream().mapToInt(AchievementDefinition::getRewardXp).sum();

        int newXp = xpBefore + baseXpDelta + bonusXp;
        int newLevel = LevelCalculator.levelForXp(newXp);

        user.setXp(newXp);
        user.setLevel(newLevel);
        userRepo.save(user);

        return XpResultDto.builder()
                .xp(newXp)
                .level(newLevel)
                .leveledUp(newLevel > levelBefore)
                .xpGained(baseXpDelta + bonusXp)
                .requiredXpForNextLevel(LevelCalculator.requiredXpForNextLevel(newLevel))
                .newlyUnlockedAchievements(newlyUnlocked.stream().map(AchievementDefinition::getCode).toList())
                .build();
    }
}