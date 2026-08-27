package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.AnswerUpvote;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

@Repository
public interface AnswerUpvoteRepo extends JpaRepository<AnswerUpvote, Long> {
    Optional<AnswerUpvote> findByAnswerIdAndUserId(Long answerId, Long userId);
    boolean existsByAnswerIdAndUserId(Long answerId, Long userId);

    @Modifying
    @Query("DELETE FROM AnswerUpvote au WHERE au.answer.id = :answerId")
    void deleteByAnswerId(@Param("answerId") Long answerId);

    @Modifying
    @Query("DELETE FROM AnswerUpvote au WHERE au.user.id = :userId")
    void deleteByUserId(@Param("userId") Long userId);

    @Query(value = """
    SELECT CAST(au.created_at AS date) as day, COUNT(*) as cnt
    FROM answer_upvotes au
    JOIN answers a ON a.id = au.answer_id
    WHERE a.user_id = :userId AND au.created_at >= :since
    GROUP BY CAST(au.created_at AS date)
    ORDER BY CAST(au.created_at AS date)
    """, nativeQuery = true)
    List<Object[]> countUpvotesReceivedByDaySince(@Param("userId") Long userId, @Param("since") LocalDateTime since);
}