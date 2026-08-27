package com.devthing.devthing_spring.dto.question;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
public class AiAnswerDto {
    private Long id;
    private String answer;
    private LocalDateTime createdAt;
}
