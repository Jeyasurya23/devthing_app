package com.devthing.devthing_spring.service.notification;

import com.devthing.devthing_spring.dto.notification.NotificationDto;
import com.devthing.devthing_spring.enums.notification.NotificationType;
import com.devthing.devthing_spring.model.notification.Notification;
import com.devthing.devthing_spring.model.question.Question;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.notification.NotificationRepo;
import com.devthing.devthing_spring.repo.user.UserRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

import java.util.List;

@Service
public class NotificationService {

    @Autowired
    private NotificationRepo notificationRepo;

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private PushNotificationService pushNotificationService;

    public List<NotificationDto> getMyNotifications(String username) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        List<Notification> list =
                notificationRepo.findByRecipientIdOrderByCreatedAtDesc(user.getId());

        return list.stream()
                .map(this::toDto)
                .toList();
    }

    public long getUnreadCount(String username) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        return notificationRepo.countByRecipientIdAndIsReadFalse(user.getId());
    }

    @Transactional
    public void markAllAsRead(String username) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        notificationRepo.markAllAsRead(user.getId());
    }

    @Transactional
    public void markAsRead(String username, Long notificationId) {
        Notification notification = notificationRepo.findById(notificationId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Notification not found"));

        // Use 404 instead of 403 here so we don't leak whether a notification
        // belonging to someone else exists.
        if (!notification.getRecipient().getUsername().equals(username)) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND, "Notification not found");
        }

        if (notification.isRead()) {
            return;
        }

        notification.setRead(true);
        notificationRepo.save(notification);
    }

    // ──────────────── Internal triggers (called from QuestionService) ────────────────

    public void notifyAnswer(Users recipient, Users actor, Question question) {
        if (recipient.getId().equals(actor.getId())) return;

        Notification notification = new Notification();
        notification.setRecipient(recipient);
        notification.setType(NotificationType.ANSWER);
        notification.setMessage(actor.getUsername() + " answered your question");
        notification.setQuestion(question);
        notificationRepo.save(notification);

        pushNotificationService.sendToUser(
                recipient, "New Answer", notification.getMessage(), notification.getId()
        );
    }

    public void notifyUpvote(Users recipient, Users actor, Question question, String contentLabel) {
        if (recipient.getId().equals(actor.getId())) return;

        Notification notification = new Notification();
        notification.setRecipient(recipient);
        notification.setType(NotificationType.UPVOTE);
        notification.setMessage(actor.getUsername() + " upvoted your " + contentLabel);
        notification.setQuestion(question);
        notificationRepo.save(notification);

        pushNotificationService.sendToUser(
                recipient, "New Upvote", notification.getMessage(), notification.getId()
        );
    }

    public void notifyAiAnswer(Users recipient, Question question) {
        Notification notification = new Notification();
        notification.setRecipient(recipient);
        notification.setType(NotificationType.AI);
        notification.setMessage("DevAI generated an answer for your question");
        notification.setQuestion(question);
        notificationRepo.save(notification);

        pushNotificationService.sendToUser(
                recipient, "DevAI Answer", notification.getMessage(), notification.getId()
        );
    }

    private NotificationDto toDto(Notification n) {
        return NotificationDto.builder()
                .id(n.getId())
                .type(n.getType().name().toLowerCase())
                .message(n.getMessage())
                .threadId(n.getQuestion() != null ? n.getQuestion().getId() : null)
                .isRead(n.isRead())
                .createdAt(n.getCreatedAt())
                .build();
    }
}