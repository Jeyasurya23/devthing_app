package com.devthing.devthing_spring.dto.user;

import jakarta.validation.constraints.Size;
import java.util.List;

public record PinnedBadgesRequest(
        @Size(max = 5, message = "You can pin at most 5 badges")
        List<String> codes
) {}