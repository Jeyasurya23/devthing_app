package com.devthing.devthing_spring.service.notification;

import com.devthing.devthing_spring.repo.notification.NotificationRepo;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;

@Component
public class NotificationCleanupScheduler {

    private static final Logger log = LoggerFactory.getLogger(NotificationCleanupScheduler.class);
    private static final int RETENTION_DAYS = 30;

    @Autowired
    private NotificationRepo notificationRepo;

    // Runs once a day at 3:00 AM server time.
    @Scheduled(cron = "0 0 3 * * *")
    @Transactional
    public void cleanupOldNotifications() {
        LocalDateTime cutoff = LocalDateTime.now().minusDays(RETENTION_DAYS);
        int deleted = notificationRepo.deleteByCreatedAtBefore(cutoff);
        if (deleted > 0) {
            log.info("Deleted {} notifications older than {} days", deleted, RETENTION_DAYS);
        }
    }
}