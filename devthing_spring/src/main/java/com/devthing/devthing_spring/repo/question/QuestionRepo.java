package com.devthing.devthing_spring.repo.question;

import com.devthing.devthing_spring.model.question.Question;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.time.LocalDateTime;
import java.util.List;

@Repository
public interface QuestionRepo extends JpaRepository<Question, Long> {
    List<Question> findByUserId(Long userId);

    // search by title, description, tags
    @Query("""
        SELECT DISTINCT q FROM Question q
        LEFT JOIN q.tags t
        WHERE LOWER(q.title) LIKE LOWER(CONCAT('%', :query, '%'))
        OR LOWER(q.description) LIKE LOWER(CONCAT('%', :query, '%'))
        OR LOWER(t) LIKE LOWER(CONCAT('%', :query, '%'))
    """)
    List<Question> search(@Param("query") String query);

    // trending = top by votes
    List<Question> findTop10ByOrderByVotesDesc();

    // popular tags query
    @Query("""
        SELECT t, COUNT(t) as cnt FROM Question q
        JOIN q.tags t
        GROUP BY t
        ORDER BY cnt DESC
        LIMIT 10
    """)
    List<Object[]> findPopularTags();

    @Query("SELECT DISTINCT q FROM Question q JOIN q.answerList a WHERE a.user.id = :userId")
    List<Question> findQuestionsAnsweredByUser(@Param("userId") Long userId);

    long countByUserId(Long userId);

    @Query("SELECT COALESCE(SUM(q.votes), 0) FROM Question q WHERE q.user.id = :userId")
    long sumVotesByUserId(@Param("userId") Long userId);

    @Query("SELECT t, COUNT(t) FROM Question q JOIN q.tags t WHERE q.user.id = :userId GROUP BY t")
    List<Object[]> countTagsForPostedQuestions(@Param("userId") Long userId);

    @Query("SELECT t, COUNT(t) FROM Question q JOIN q.tags t JOIN q.answerList a WHERE a.user.id = :userId GROUP BY t")
    List<Object[]> countTagsForAnsweredQuestions(@Param("userId") Long userId);

    @Query(value = """
    SELECT CAST(created_at AS date) as day, COUNT(*) as cnt
    FROM questions
    WHERE user_id = :userId AND created_at >= :since
    GROUP BY CAST(created_at AS date)
    ORDER BY CAST(created_at AS date)
    """, nativeQuery = true)
    List<Object[]> countQuestionsByDaySince(@Param("userId") Long userId, @Param("since") LocalDateTime since);
}
