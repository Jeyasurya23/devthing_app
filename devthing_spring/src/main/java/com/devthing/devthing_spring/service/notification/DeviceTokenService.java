package com.devthing.devthing_spring.service.notification;

import com.devthing.devthing_spring.model.notification.DeviceToken;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.notification.DeviceTokenRepo;
import com.devthing.devthing_spring.repo.user.UserRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.server.ResponseStatusException;

@Service
public class DeviceTokenService {

    @Autowired
    private DeviceTokenRepo deviceTokenRepo;

    @Autowired
    private UserRepo userRepo;

    @Transactional
    public void registerToken(String username, String token, String platform) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(HttpStatus.NOT_FOUND, "User not found"));

        // If this exact token already exists, just update its owner/platform
        // (covers token reuse across accounts on same device, e.g. logout/login as different user)
        DeviceToken deviceToken = deviceTokenRepo.findByToken(token)
                .orElseGet(DeviceToken::new);

        deviceToken.setUser(user);
        deviceToken.setToken(token);
        deviceToken.setPlatform(platform);

        deviceTokenRepo.save(deviceToken);
    }

    @Transactional
    public void unregisterToken(String token) {
        deviceTokenRepo.deleteByToken(token);
    }
}