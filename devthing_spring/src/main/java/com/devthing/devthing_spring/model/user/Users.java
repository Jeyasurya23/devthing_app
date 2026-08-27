package com.devthing.devthing_spring.model.user;

import com.devthing.devthing_spring.enums.user.SubscriptionType;
import com.devthing.devthing_spring.enums.user.UserRole;
import com.devthing.devthing_spring.model.question.Answer;
import com.devthing.devthing_spring.model.question.AnswerUpvote;
import com.devthing.devthing_spring.model.question.Question;
import com.devthing.devthing_spring.model.question.QuestionUpvote;
import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Data
@Entity
@Table(name = "users")
public class Users {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String username;

    private String fullName;

    @Column(unique = true)
    private String email;

    @Column(name = "pending_email", unique = true)
    private String pendingEmail;

    private String password;

    @Column(length = 1000)
    private String description;

    @Enumerated(EnumType.STRING)
    private SubscriptionType subscriptionType = SubscriptionType.FREE;

    private Integer devAiUsed = 0;

    private Integer xp = 0;

    private Integer level = 1;

    private LocalDateTime createdAt;

    private boolean verified;

    private boolean active = true;

    @Column(name = "refresh_token")
    private String refreshToken;

    @Column(name = "refresh_token_expires_at")
    private LocalDateTime refreshTokenExpiresAt;

    @Column(name = "verification_code")
    private String verificationCode;

    @Column(name = "verification_expiration")
    private LocalDateTime verificationCodeExpiresAt;

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(
            name = "users_tech_stacks",
            joinColumns = @JoinColumn(name = "users_id")
    )
    @Column(name = "tech_stacks")
    private List<String> techStacks = new ArrayList<>();

    @ElementCollection(fetch = FetchType.EAGER)
    @CollectionTable(name = "user_pinned_badges", joinColumns = @JoinColumn(name = "user_id"))
    @Column(name = "badge_code")
    @OrderColumn(name = "badge_order")
    private List<String> pinnedBadges = new ArrayList<>();

    @Enumerated(EnumType.STRING)
    private UserRole role = UserRole.USER;

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Question> questions = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<Answer> answerList = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<AnswerUpvote> answerUpvotes = new ArrayList<>();

    @OneToMany(mappedBy = "user", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<QuestionUpvote> questionUpvotes = new ArrayList<>();

    @PrePersist
    public void prePersist() {
        createdAt = LocalDateTime.now();
    }
}