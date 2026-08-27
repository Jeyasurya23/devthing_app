package com.devthing.devthing_spring.dto.user;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class AuthResponse {

    private String token;
    private String refreshToken;
    private long expiresAt;
    private long refreshExpiresAt;
    private UserResponse user;
}
