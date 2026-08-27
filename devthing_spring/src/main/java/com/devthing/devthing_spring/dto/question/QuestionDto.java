package com.devthing.devthing_spring.dto.question;

import com.devthing.devthing_spring.dto.user.UserResponse;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.time.LocalDateTime;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class QuestionDto {
    private Long id;
    private String title;
    private String description;
    private List<String> tags;
    private Boolean hasAiAnswer;
    private int votes;
    private int answers;
    private int views;
    private boolean isUpvoted;
    private LocalDateTime createdAt;
    private UserResponse user;
    private AiAnswerDto aiAnswer;
    private List<AnswerDto> answerList;
}