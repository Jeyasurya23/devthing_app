package com.devthing.devthing_spring.controller.question;

import com.devthing.devthing_spring.dto.question.AnswerDto;
import com.devthing.devthing_spring.dto.question.QuestionDto;
import com.devthing.devthing_spring.service.question.QuestionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;
import java.util.Map;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api")
public class QuestionController {

    @Autowired
    private QuestionService service;

    // ──────────────────────── Questions ────────────────────────

    @GetMapping("/questions")
    public ResponseEntity<List<QuestionDto>> getAllQuestions() {
        return ResponseEntity.ok(service.getAllQuestions());
    }

    @GetMapping("/questions/me")
    public ResponseEntity<List<QuestionDto>> getMyQuestions(
            @AuthenticationPrincipal UserDetails userDetails) {
        return ResponseEntity.ok(service.getMyQuestions(userDetails.getUsername()));
    }

    @GetMapping("/questions/answered")
    public ResponseEntity<List<QuestionDto>> getAnsweredQuestions(
            @AuthenticationPrincipal UserDetails userDetails) {
        return ResponseEntity.ok(service.getQuestionsAnsweredByUser(userDetails.getUsername()));
    }

    @GetMapping("/questions/search")
    public ResponseEntity<List<QuestionDto>> search(@RequestParam String query) {
        return ResponseEntity.ok(service.search(query));
    }

    @GetMapping("/questions/trending")
    public ResponseEntity<List<QuestionDto>> trending() {
        return ResponseEntity.ok(service.getTrendingQuestions());
    }

    @GetMapping("/questions/popular-tags")
    public ResponseEntity<Map<String, Long>> popularTags() {
        return ResponseEntity.ok(service.getPopularTags());
    }

    @GetMapping("/questions/user/{userId}")
    public ResponseEntity<List<QuestionDto>> getUserQuestions(@PathVariable Long userId) {
        return ResponseEntity.ok(service.getUserQuestions(userId));
    }

    @PostMapping("/questions/{questionId}/upvote")
    public ResponseEntity<QuestionDto> toggleQuestionUpvote(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long questionId) {
        return ResponseEntity.ok(service.toggleQuestionUpvote(userDetails.getUsername(), questionId));
    }

    @GetMapping("/questions/{id}")
    public ResponseEntity<QuestionDto> getQuestion(
            @PathVariable Long id,
            @AuthenticationPrincipal UserDetails userDetails) {
        String username = userDetails != null ? userDetails.getUsername() : null;
        return ResponseEntity.ok(service.getQuestion(id, username));
    }

    @PostMapping("/questions")
    public ResponseEntity<QuestionDto> postQuestion(
            @AuthenticationPrincipal UserDetails userDetails,
            @RequestBody QuestionDto request) {
        return ResponseEntity.ok(service.postQuestion(userDetails.getUsername(), request));
    }

    @PutMapping("/questions/{id}")
    public ResponseEntity<QuestionDto> editQuestion(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long id,
            @RequestBody QuestionDto request) {
        return ResponseEntity.ok(service.editQuestion(userDetails.getUsername(), id, request));
    }

    @DeleteMapping("/questions/{id}")
    public ResponseEntity<Void> deleteQuestion(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long id) {
        service.deleteQuestion(userDetails.getUsername(), id);
        return ResponseEntity.noContent().build();
    }

    // ──────────────────────── Answers ────────────────────────

    @PostMapping("/questions/{questionId}/answers")
    public ResponseEntity<AnswerDto> postAnswer(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long questionId,
            @RequestBody AnswerDto request) {
        return ResponseEntity.ok(service.postAnswer(userDetails.getUsername(), questionId, request));
    }

    @PutMapping("/answers/{answerId}")
    public ResponseEntity<AnswerDto> editAnswer(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long answerId,
            @RequestBody AnswerDto request) {
        return ResponseEntity.ok(service.editAnswer(userDetails.getUsername(), answerId, request));
    }

    @DeleteMapping("/answers/{answerId}")
    public ResponseEntity<Void> deleteAnswer(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long answerId) {
        service.deleteAnswer(userDetails.getUsername(), answerId);
        return ResponseEntity.noContent().build();
    }

    @PostMapping("/answers/{answerId}/upvote")
    public ResponseEntity<AnswerDto> toggleAnswerUpvote(
            @AuthenticationPrincipal UserDetails userDetails,
            @PathVariable Long answerId) {
        return ResponseEntity.ok(service.toggleAnswerUpvote(userDetails.getUsername(), answerId));
    }

    @GetMapping("/user/{userId}/answered")
    public ResponseEntity<List<QuestionDto>> getQuestionsAnsweredByUserId(@PathVariable Long userId) {
        return ResponseEntity.ok(service.getQuestionsAnsweredByUserId(userId));
    }
}