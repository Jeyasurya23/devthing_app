package com.devthing.devthing_spring.controller.settings;

import com.devthing.devthing_spring.model.settings.PrivacyPolicy;
import com.devthing.devthing_spring.model.settings.TermsAndConditions;
import com.devthing.devthing_spring.service.settings.SettingsService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("api/settings")
public class SettingsController {

    @Autowired
    private SettingsService service;

    @GetMapping("/privacy-policy")
    public ResponseEntity<PrivacyPolicy> privacyPolicy(){
        return ResponseEntity.ok(service.privacyPolicy());
    }

    @GetMapping("/terms")
    public ResponseEntity<TermsAndConditions> terms(){
        return  ResponseEntity.ok(service.terms());
    }
}
