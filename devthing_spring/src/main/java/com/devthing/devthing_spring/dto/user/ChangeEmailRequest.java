package com.devthing.devthing_spring.dto.user;

public record ChangeEmailRequest(
        String newEmail,
        String password
) {}
