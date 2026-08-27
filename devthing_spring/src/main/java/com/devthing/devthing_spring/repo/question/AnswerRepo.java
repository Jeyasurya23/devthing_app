package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.Answer;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface AnswerRepo extends JpaRepository<Answer, Long> {
    List<Answer> findByUserId(Long userId);

    long countByUserId(Long userId);

    List<Answer> findByQuestionId(Long questionId);

    @Query("SELECT COALESCE(SUM(a.upvotes), 0) FROM Answer a WHERE a.user.id = :userId")
    long sumUpvotesByUserId(@Param("userId") Long userId);

    @Query(value = """
    SELECT CAST(created_at AS date) as day, COUNT(*) as cnt
    FROM answers
    WHERE user_id = :userId AND created_at >= :since
    GROUP BY CAST(created_at AS date)
    ORDER BY CAST(created_at AS date)
    """, nativeQuery = true)
    List<Object[]> countAnswersByDaySince(@Param("userId") Long userId, @Param("since") LocalDateTime since);
}