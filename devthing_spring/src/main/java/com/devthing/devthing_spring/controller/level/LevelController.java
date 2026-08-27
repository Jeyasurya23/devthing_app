package com.devthing.devthing_spring.controller.level;

import com.devthing.devthing_spring.config.LevelTierRegistry;
import com.devthing.devthing_spring.model.level.LevelTier;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/levels")
public class LevelController {

    @GetMapping("/tiers")
    public List<LevelTier> getAllTiers() {
        return LevelTierRegistry.ALL;
    }
}