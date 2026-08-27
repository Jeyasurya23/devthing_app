package com.devthing.devthing_spring.dto.user;

public record ForgotPasswordRequest(
        String email,
        String otp,
        String newPassword
) {}
