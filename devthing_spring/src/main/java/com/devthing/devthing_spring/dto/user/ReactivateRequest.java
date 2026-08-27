package com.devthing.devthing_spring.dto.user;

public record ReactivateRequest(
        String email,
        String password
) {}
