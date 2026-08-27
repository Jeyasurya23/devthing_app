package com.devthing.devthing_spring.controller.notification;

import com.devthing.devthing_spring.dto.notification.DeviceTokenDto;
import com.devthing.devthing_spring.service.notification.DeviceTokenService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/devices")
public class DeviceTokenController {

    @Autowired
    private DeviceTokenService service;

    @PostMapping
    public ResponseEntity<String> register(
            @AuthenticationPrincipal UserDetails userDetails,
            @RequestBody DeviceTokenDto dto) {
        service.registerToken(userDetails.getUsername(), dto.token(), dto.platform());
        return ResponseEntity.ok("registered");
    }

    @DeleteMapping
    public ResponseEntity<String> unregister(@RequestBody DeviceTokenDto dto) {
        service.unregisterToken(dto.token());
        return ResponseEntity.ok("unregistered");
    }
}