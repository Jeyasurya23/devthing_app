package com.devthing.devthing_spring.controller.xp;

import com.devthing.devthing_spring.config.LevelTierRegistry;
import com.devthing.devthing_spring.constants.LevelCalculator;
import com.devthing.devthing_spring.dto.achievement.AchievementDto;
import com.devthing.devthing_spring.dto.stats.DailyActivityDto;
import com.devthing.devthing_spring.dto.stats.DayDetailDto;
import com.devthing.devthing_spring.dto.stats.HeatmapDayDto;
import com.devthing.devthing_spring.dto.xp.XpDto;
import com.devthing.devthing_spring.dto.stats.TechStackDto;
import com.devthing.devthing_spring.model.level.LevelTier;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.question.AnswerRepo;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import com.devthing.devthing_spring.repo.user.UserRepo;
import com.devthing.devthing_spring.service.achievement.AchievementService;
import com.devthing.devthing_spring.service.stats.ActivityStatsService;
import com.devthing.devthing_spring.service.stats.TechStackStatsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/users/me")
public class XpController {

    @Autowired private UserRepo userRepo;
    @Autowired private QuestionRepo questionRepo;
    @Autowired private AnswerRepo answerRepo;
    @Autowired private AchievementService achievementService;
    @Autowired private TechStackStatsService techStackStatsService;
    @Autowired private ActivityStatsService activityStatsService;

    @GetMapping("/xp")
    public XpDto getMyXp(@AuthenticationPrincipal UserDetails principal) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));

        int xp = user.getXp() == null ? 0 : user.getXp();
        int level = user.getLevel() == null ? 1 : user.getLevel();

        LevelTier tier = LevelTierRegistry.forLevel(level);
        LevelTier nextTier = LevelTierRegistry.next(tier);

        return XpDto.builder()
                .xp(xp)
                .level(level)
                .requiredXpForNextLevel(LevelCalculator.requiredXpForNextLevel(level))
                .currentLevelFloorXp(LevelCalculator.currentLevelFloorXp(level))
                .maxLevel(LevelCalculator.isMaxLevel(level))
                .tierKey(tier.getKey())
                .tierTitle(tier.getTitle())
                .tierIconKey(tier.getIconKey())
                .tierColorHex(tier.getColorHex())
                .tierMinLevel(tier.getMinLevel())
                .tierMaxLevel(tier.getMaxLevel())
                .nextTierTitle(nextTier == null ? null : nextTier.getTitle())
                .build();
    }

    @GetMapping("/achievements")
    public List<AchievementDto> getMyAchievements(@AuthenticationPrincipal UserDetails principal) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));

        int questions = (int) questionRepo.countByUserId(user.getId());
        int answers = (int) answerRepo.countByUserId(user.getId());
        long answerUpvotes = answerRepo.sumUpvotesByUserId(user.getId());
        long questionUpvotes = questionRepo.sumVotesByUserId(user.getId());
        int upvotes = (int) (answerUpvotes + questionUpvotes);
        int devAiUsed = user.getDevAiUsed() == null ? 0 : user.getDevAiUsed();
        int level = user.getLevel();

        return achievementService.getAllForUser(user, questions, answers, upvotes, devAiUsed, level);
    }

    @GetMapping("/tech-stacks")
    public List<TechStackDto> getMyTechStacks(@AuthenticationPrincipal UserDetails principal) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));
        return techStackStatsService.getTechStacksForUser(user.getId());
    }

    @GetMapping("/weekly-activity")
    public List<DailyActivityDto> getMyWeeklyActivity(@AuthenticationPrincipal UserDetails principal) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));
        return activityStatsService.getWeeklyActivity(user.getId());
    }

    @GetMapping("/heatmap")
    public List<HeatmapDayDto> getMyHeatmap(
            @AuthenticationPrincipal UserDetails principal,
            @RequestParam int year,
            @RequestParam int month) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));
        return activityStatsService.getHeatmap(user.getId(), year, month);
    }

    @GetMapping("/heatmap/day")
    public DayDetailDto getMyDayDetail(
            @AuthenticationPrincipal UserDetails principal,
            @RequestParam String date) {
        Users user = userRepo.getByUsername(principal.getUsername())
                .orElseThrow(() -> new RuntimeException("User not found"));
        return activityStatsService.getDayDetail(user.getId(), java.time.LocalDate.parse(date));
    }
}