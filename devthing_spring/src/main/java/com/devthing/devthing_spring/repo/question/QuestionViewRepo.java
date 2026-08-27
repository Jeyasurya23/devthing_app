package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.QuestionView;
import jakarta.transaction.Transactional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.stereotype.Repository;

@Repository
public interface QuestionViewRepo extends JpaRepository<QuestionView, Long> {
    boolean existsByQuestionIdAndUserId(Long questionId, Long userId);

    @Transactional
    @Modifying
    void deleteByQuestionId(Long questionId);
}
