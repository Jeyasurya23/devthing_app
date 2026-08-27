package com.devthing.devthing_spring.service.question;

import com.devthing.devthing_spring.constants.XpConstants;
import com.devthing.devthing_spring.dto.question.AiAnswerDto;
import com.devthing.devthing_spring.dto.question.AnswerDto;
import com.devthing.devthing_spring.dto.question.QuestionDto;
import com.devthing.devthing_spring.dto.user.UserResponse;
import com.devthing.devthing_spring.enums.user.SubscriptionType;
import com.devthing.devthing_spring.model.question.*;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.notification.NotificationRepo;
import com.devthing.devthing_spring.repo.question.*;
import com.devthing.devthing_spring.repo.user.UserRepo;
import com.devthing.devthing_spring.service.ai.GeminiClient;
import com.devthing.devthing_spring.service.notification.NotificationService;
import com.devthing.devthing_spring.service.user.UserService;
import com.devthing.devthing_spring.service.xp.XpService;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.scheduling.annotation.Async;
import org.springframework.stereotype.Service;
import org.springframework.web.server.ResponseStatusException;

import java.time.LocalDateTime;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

@Service
public class QuestionService {

    @Autowired
    private QuestionRepo questionRepo;

    @Autowired
    private AnswerRepo answerRepo;

    @Autowired
    private UserRepo userRepo;

    @Autowired
    private UserService userService;

    @Autowired
    private AnswerUpvoteRepo answerUpvoteRepo;

    @Autowired
    private QuestionUpvoteRepo questionUpvoteRepo;

    @Autowired
    private NotificationService notificationService;

    @Autowired
    private NotificationRepo notificationRepo;

    @Autowired
    private QuestionViewRepo questionViewRepo;

    @Autowired
    private XpService xpService;

    @Autowired
    private AiAnswerRepo aiAnswerRepo;

    @Autowired
    private GeminiClient geminiClient;

    @Value("${gemini.free-limit}")
    private int freeAiLimit;

    // ──────────────── Questions ────────────────

    public List<QuestionDto> getAllQuestions() {
        return questionRepo.findAll()
                .stream()
                .map(this::toDto)
                .toList();
    }

    @Transactional
    public QuestionDto getQuestion(Long id, String username) {

        Question q = questionRepo.findById(id)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Question not found"));

        Users viewer = username != null
                ? userRepo.getByUsername(username).orElse(null)
                : null;

        if (viewer != null && !q.getUser().getId().equals(viewer.getId())) {

            boolean alreadyViewed = questionViewRepo
                    .existsByQuestionIdAndUserId(q.getId(), viewer.getId());

            if (!alreadyViewed) {

                q.setViews(q.getViews() + 1);

                questionViewRepo.save(
                        QuestionView.builder()
                                .question(q)
                                .user(viewer)
                                .viewedAt(LocalDateTime.now())
                                .build()
                );

                questionRepo.save(q);
            }
        }

        return toDto(q, viewer != null ? viewer.getId() : null);
    }

    public List<QuestionDto> getUserQuestions(Long userId) {
        return questionRepo.findByUserId(userId)
                .stream()
                .map(this::toDto)
                .toList();
    }

    public List<QuestionDto> getMyQuestions(String username) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));
        return questionRepo.findByUserId(user.getId())
                .stream()
                .map(this::toDto)
                .toList();
    }

    public List<QuestionDto> getQuestionsAnsweredByUser(String username) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));
        return questionRepo.findQuestionsAnsweredByUser(user.getId())
                .stream()
                .map(this::toDto)
                .toList();
    }

    public QuestionDto postQuestion(String username, QuestionDto request) {

        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        boolean useAi = Boolean.TRUE.equals(request.getHasAiAnswer());

        if (useAi &&
                user.getSubscriptionType() == SubscriptionType.FREE &&
                user.getDevAiUsed() >= freeAiLimit) {

            throw new ResponseStatusException(
                    HttpStatus.FORBIDDEN,
                    "You have reached your free AI limit. Upgrade to Pro to continue."
            );
        }

        Question question = new Question();
        question.setTitle(request.getTitle());
        question.setDescription(request.getDescription());
        question.setTags(request.getTags());
        question.setHasAiAnswer(useAi);
        question.setUser(user);

        Question saved = questionRepo.save(question);

        if (useAi) {
            user.setDevAiUsed(user.getDevAiUsed() + 1);
            userRepo.save(user);

            generateAiAnswerAsync(saved.getId(), user.getId());
        }

        xpService.awardXp(user.getId(), XpConstants.XP_PER_QUESTION);
        return toDto(saved);
    }

    public QuestionDto editQuestion(String username, Long questionId, QuestionDto request) {
        Question question = questionRepo.findById(questionId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Question not found"));

        if (!question.getUser().getUsername().equals(username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Not your question");
        }

        if (request.getTitle() != null) question.setTitle(request.getTitle());
        if (request.getDescription() != null) question.setDescription(request.getDescription());
        if (request.getTags() != null) question.setTags(request.getTags());

        return toDto(questionRepo.save(question));
    }

    @Transactional
    public void deleteQuestion(String username, Long questionId) {
        Question question = questionRepo.findById(questionId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Question not found"));

        if (!question.getUser().getUsername().equals(username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Not your question");
        }

        // Explicit cleanup as safety net alongside entity cascades
        for (Answer answer : question.getAnswerList()) {
            answerUpvoteRepo.deleteByAnswerId(answer.getId());
        }
        questionUpvoteRepo.deleteByQuestionId(questionId);
        questionViewRepo.deleteByQuestionId(questionId);
        notificationRepo.deleteByQuestionId(questionId);

        questionRepo.delete(question);
    }

    public QuestionDto toggleQuestionUpvote(String username, Long questionId) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        Question question = questionRepo.findById(questionId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Question not found"));

        var existing = questionUpvoteRepo.findByQuestionIdAndUserId(questionId, user.getId());

        if (existing.isPresent()) {
            questionUpvoteRepo.delete(existing.get());
            question.setVotes(Math.max(0, question.getVotes() - 1));
        } else {
            QuestionUpvote upvote = new QuestionUpvote();
            upvote.setQuestion(question);
            upvote.setUser(user);
            questionUpvoteRepo.save(upvote);
            question.setVotes(question.getVotes() + 1);

            notificationService.notifyUpvote(question.getUser(), user, question, "question");
            xpService.awardXp(question.getUser().getId(), XpConstants.XP_PER_UPVOTE_RECEIVED);
        }

        questionRepo.save(question);
        return toDto(question, user.getId());
    }

    // ──────────────── Answers ────────────────

    public AnswerDto postAnswer(String username, Long questionId, AnswerDto request) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        Question question = questionRepo.findById(questionId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Question not found"));

        Answer answer = new Answer();
        answer.setUser(user);
        answer.setQuestion(question);
        answer.setAnswer(request.getAnswer());

        question.setAnswers(question.getAnswers() + 1);
        questionRepo.save(question);

        Answer saved = answerRepo.save(answer);

        xpService.awardXp(user.getId(), XpConstants.XP_PER_ANSWER);

        notificationService.notifyAnswer(question.getUser(), user, question);

        return toAnswerDto(saved);
    }

    public AnswerDto editAnswer(String username, Long answerId, AnswerDto request) {
        Answer answer = answerRepo.findById(answerId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Answer not found"));

        if (!answer.getUser().getUsername().equals(username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Not your answer");
        }

        answer.setAnswer(request.getAnswer());

        return toAnswerDto(answerRepo.save(answer));
    }

    @Transactional
    public void deleteAnswer(String username, Long answerId) {
        Answer answer = answerRepo.findById(answerId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Answer not found"));

        if (!answer.getUser().getUsername().equals(username)) {
            throw new ResponseStatusException(HttpStatus.FORBIDDEN, "Not your answer");
        }

        Question question = answer.getQuestion();
        question.setAnswers(Math.max(0, question.getAnswers() - 1));
        questionRepo.save(question);

        answerUpvoteRepo.deleteByAnswerId(answerId);
        answerRepo.delete(answer);
    }

    public AnswerDto toggleAnswerUpvote(String username, Long answerId) {
        Users user = userRepo.getByUsername(username)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        Answer answer = answerRepo.findById(answerId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Answer not found"));

        var existing = answerUpvoteRepo.findByAnswerIdAndUserId(answerId, user.getId());

        if (existing.isPresent()) {
            answerUpvoteRepo.delete(existing.get());
            answer.setUpvotes(Math.max(0, answer.getUpvotes() - 1));
        } else {
            AnswerUpvote upvote = new AnswerUpvote();
            upvote.setAnswer(answer);
            upvote.setUser(user);
            answerUpvoteRepo.save(upvote);
            answer.setUpvotes(answer.getUpvotes() + 1);

            notificationService.notifyUpvote(answer.getUser(), user, answer.getQuestion(), "answer");
            xpService.awardXp(answer.getUser().getId(), XpConstants.XP_PER_UPVOTE_RECEIVED);
        }

        answerRepo.save(answer);
        return toAnswerDto(answer, user.getId());
    }

    public List<QuestionDto> getQuestionsAnsweredByUserId(Long userId) {
        userRepo.findById(userId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "User not found"));

        return questionRepo.findQuestionsAnsweredByUser(userId)
                .stream()
                .map(this::toDto)
                .toList();
    }

    // ──────────────── Search ────────────────

    public List<QuestionDto> search(String query) {
        return questionRepo.search(query)
                .stream()
                .map(this::toDto)
                .toList();
    }

    public List<QuestionDto> getTrendingQuestions() {
        return questionRepo.findTop10ByOrderByVotesDesc()
                .stream()
                .map(this::toDto)
                .toList();
    }

    public Map<String, Long> getPopularTags() {
        return questionRepo.findPopularTags()
                .stream()
                .collect(Collectors.toMap(
                        row -> (String) row[0],
                        row -> (Long) row[1],
                        (a, b) -> a,
                        LinkedHashMap::new
                ));
    }

    // ──────────────── Mappers ────────────────

    private QuestionDto toDto(Question q) {
        return toDto(q, null);
    }

    private QuestionDto toDto(Question q, Long viewerId) {
        boolean isUpvoted = viewerId != null &&
                questionUpvoteRepo.existsByQuestionIdAndUserId(q.getId(), viewerId);

        return QuestionDto.builder()
                .id(q.getId())
                .title(q.getTitle())
                .description(q.getDescription())
                .tags(q.getTags())
                .hasAiAnswer(q.isHasAiAnswer())
                .votes(q.getVotes())
                .answers(q.getAnswers())
                .views(q.getViews())
                .isUpvoted(isUpvoted)
                .createdAt(q.getCreatedAt())
                .user(toUserResponse(q.getUser()))
                .aiAnswer(q.getAiAnswer() != null ? AiAnswerDto.builder()
                        .id(q.getAiAnswer().getId())
                        .answer(q.getAiAnswer().getAnswer())
                        .createdAt(q.getAiAnswer().getCreatedAt())
                        .build() : null)
                .answerList(q.getAnswerList() != null ? q.getAnswerList()
                        .stream()
                        .map(a -> toAnswerDto(a, viewerId))
                        .toList() : List.of())
                .build();
    }
    private AnswerDto toAnswerDto(Answer a) {
        return toAnswerDto(a, null);
    }

    private AnswerDto toAnswerDto(Answer a, Long viewerId) {
        boolean isUpvoted = viewerId != null &&
                answerUpvoteRepo.existsByAnswerIdAndUserId(a.getId(), viewerId);

        return AnswerDto.builder()
                .id(a.getId())
                .user(toUserResponse(a.getUser()))
                .answer(a.getAnswer())
                .upvotes(a.getUpvotes())
                .isUpvoted(isUpvoted)
                .createdAt(a.getCreatedAt())
                .build();
    }

    private UserResponse toUserResponse(Users user) {
        return userService.mapTouserResponse(user);
    }

    @Async
    public void generateAiAnswerAsync(Long questionId, Long userId) {
        try {
            Question question = questionRepo.findById(questionId).orElse(null);
            if (question == null) return;

            String answerText = geminiClient.getAnswer(question.getTitle(), question.getDescription());

            AiAnswer aiAnswer = new AiAnswer();
            aiAnswer.setAnswer(answerText);
            aiAnswer.setQuestion(question);
            aiAnswerRepo.save(aiAnswer);

            question.setAiAnswer(aiAnswer);
            question.setHasAiAnswer(true);
            questionRepo.save(question);

        } catch (Exception e) {
            Question question = questionRepo.findById(questionId).orElse(null);
            if (question != null) {
                question.setHasAiAnswer(false);
                questionRepo.save(question);
            }

            Users user = userRepo.findById(userId).orElse(null);
            if (user != null) {
                user.setDevAiUsed(Math.max(0, user.getDevAiUsed() - 1));
                userRepo.save(user);
            }
        }
    }
}