package com.devthing.devthing_spring.dto.question;

import com.devthing.devthing_spring.dto.user.UserResponse;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AnswerDto {
    private Long id;
    private UserResponse user;
    private String answer;
    private int upvotes;
    private boolean isUpvoted;
    private LocalDateTime createdAt;
}
