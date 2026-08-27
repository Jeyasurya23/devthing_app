package com.devthing.devthing_spring.dto.user;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotEmpty;
import jakarta.validation.constraints.Size;

import java.util.List;

public record UpdateProfileRequest(

        @NotBlank(message = "Full name is required")
        @Size(max = 100, message = "Full name is too long")
        String fullName,

        @NotBlank(message = "Description is required")
        @Size(max = 300, message = "Description cannot exceed 300 characters")
        String description,

        @NotEmpty(message = "Select at least one tech stack")
        List<String> techStacks

) {}