package com.devthing.devthing_spring.service.notification;

import com.devthing.devthing_spring.model.notification.DeviceToken;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.notification.DeviceTokenRepo;
import com.google.firebase.messaging.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PushNotificationService {

    @Autowired
    private DeviceTokenRepo deviceTokenRepo;

    public void sendToUser(Users user, String title, String body, Long notificationId) {
        List<DeviceToken> tokens = deviceTokenRepo.findByUserId(user.getId());

        for (DeviceToken dt : tokens) {
            Message message = Message.builder()
                    .setToken(dt.getToken())
                    .setNotification(
                            Notification.builder()
                                    .setTitle(title)
                                    .setBody(body)
                                    .build())
                    .putData("notificationId", String.valueOf(notificationId))
                    .build();

            try {
                FirebaseMessaging.getInstance().send(message);
            } catch (FirebaseMessagingException e) {
                if (e.getMessagingErrorCode() == MessagingErrorCode.UNREGISTERED) {
                    deviceTokenRepo.deleteByToken(dt.getToken());
                }
            }
        }
    }
}