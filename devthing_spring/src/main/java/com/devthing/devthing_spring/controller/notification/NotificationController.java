package com.devthing.devthing_spring.controller.notification;

import com.devthing.devthing_spring.dto.notification.NotificationDto;
import com.devthing.devthing_spring.service.notification.NotificationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/notifications")
public class NotificationController {

    @Autowired
    private NotificationService service;

    @GetMapping("/get-notification")
    public ResponseEntity<List<NotificationDto>> getMyNotifications(
            @AuthenticationPrincipal UserDetails userDetails) {
        return ResponseEntity.ok(service.getMyNotifications(userDetails.getUsername()));
    }

    @GetMapping("/unread-count")
    public ResponseEntity<Map<String, Long>> getUnreadCount(
            @AuthenticationPrincipal UserDetails userDetails) {
        return ResponseEntity.ok(Map.of("count", service.getUnreadCount(userDetails.getUsername())));
    }

    @PatchMapping("/mark-all-read")
    public ResponseEntity<String> markAllAsRead(
            @AuthenticationPrincipal UserDetails userDetails) {
        service.markAllAsRead(userDetails.getUsername());
        return ResponseEntity.ok("All notifications marked as read");
    }

    @PatchMapping("/{id}/read")
    public ResponseEntity<String> markAsRead(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long id) {
        service.markAsRead(userDetails.getUsername(), id);
        return ResponseEntity.ok("Notification marked as read");
    }
}