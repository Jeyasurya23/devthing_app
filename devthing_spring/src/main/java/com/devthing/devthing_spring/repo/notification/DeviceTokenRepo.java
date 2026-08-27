package com.devthing.devthing_spring.repo.notification;

import com.devthing.devthing_spring.model.notification.DeviceToken;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

public interface DeviceTokenRepo extends JpaRepository<DeviceToken, Long> {
    List<DeviceToken> findByUserId(Long userId);
    Optional<DeviceToken> findByToken(String token);

    @Transactional
    void deleteByToken(String token);
}