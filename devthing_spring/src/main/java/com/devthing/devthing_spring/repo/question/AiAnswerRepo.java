package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.AiAnswer;
import org.springframework.data.jpa.repository.JpaRepository;

public interface AiAnswerRepo extends JpaRepository<AiAnswer, Long> {
}