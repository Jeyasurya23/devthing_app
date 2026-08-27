package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.QuestionUpvote;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface QuestionUpvoteRepo extends JpaRepository<QuestionUpvote, Long> {
    Optional<QuestionUpvote> findByQuestionIdAndUserId(Long questionId, Long userId);
    boolean existsByQuestionIdAndUserId(Long questionId, Long userId);

    @Modifying
    @Query("DELETE FROM QuestionUpvote qu WHERE qu.question.id = :questionId")
    void deleteByQuestionId(@Param("questionId") Long questionId);

    @Modifying
    @Query("DELETE FROM QuestionUpvote qu WHERE qu.user.id = :userId")
    void deleteByUserId(@Param("userId") Long userId);

    @Query(value = """
    SELECT CAST(qu.created_at AS date) as day, COUNT(*) as cnt
    FROM question_upvotes qu
    JOIN questions q ON q.id = qu.question_id
    WHERE q.user_id = :userId AND qu.created_at >= :since
    GROUP BY CAST(qu.created_at AS date)
    ORDER BY CAST(qu.created_at AS date)
    """, nativeQuery = true)
    List<Object[]> countUpvotesReceivedByDaySince(@Param("userId") Long userId, @Param("since") LocalDateTime since);
}