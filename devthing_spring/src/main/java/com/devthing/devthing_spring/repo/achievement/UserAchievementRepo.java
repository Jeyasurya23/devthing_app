package com.devthing.devthing_spring.repo.achievement;

import com.devthing.devthing_spring.model.achievement.UserAchievement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface UserAchievementRepo extends JpaRepository<UserAchievement, Long> {
    List<UserAchievement> findByUserId(Long userId);
    Optional<UserAchievement> findByUserIdAndAchievementCode(Long userId, String code);
    boolean existsByUserIdAndAchievementCode(Long userId, String code);
}