package com.devthing.devthing_spring.service.user;

import com.devthing.devthing_spring.config.LevelTierRegistry;
import com.devthing.devthing_spring.dto.achievement.AchievementDto;
import com.devthing.devthing_spring.dto.user.*;
import com.devthing.devthing_spring.exception.EmailNotVerifiedException;
import com.devthing.devthing_spring.model.level.LevelTier;
import com.devthing.devthing_spring.model.question.Answer;
import com.devthing.devthing_spring.model.question.Question;
import com.devthing.devthing_spring.model.user.*;
import com.devthing.devthing_spring.repo.question.AnswerRepo;
import com.devthing.devthing_spring.repo.question.AnswerUpvoteRepo;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import com.devthing.devthing_spring.repo.question.QuestionUpvoteRepo;
import com.devthing.devthing_spring.repo.user.UserRepo;
import com.devthing.devthing_spring.service.achievement.AchievementService;
import jakarta.mail.MessagingException;
import jakarta.transaction.Transactional;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;
import java.util.Random;

@Service
public class UserService {

    @Autowired
    private UserRepo repo;

    @Autowired
    public AuthenticationManager authManager;

    @Autowired
    private JWTService jwtService;

    @Autowired
    private EmailService emailService;

    // @Autowired
    // private EmailServiceBrevo emailServiceBrevo;

    @Autowired
    private QuestionRepo questionRepo;

    @Autowired
    private AnswerRepo answerRepo;

    @Autowired
    private AnswerUpvoteRepo answerUpvoteRepo;

    @Autowired
    private QuestionUpvoteRepo questionUpvoteRepo;

    @Autowired
    private AchievementService achievementService;

    private final BCryptPasswordEncoder encoder = new BCryptPasswordEncoder(12);

    // --------------------------------------------- AUTH ---------------------------------------------

    public SignupResponse signup(SignUpRequest request){

        if (repo.existsByEmail(request.getEmail())) {
            throw new RuntimeException("Email already exists");
        }
        if (repo.existsByUsername(request.getUsername())) {
            throw new RuntimeException("Username already exists");
        }
        if (request.getUsername().contains("@")) {
            throw new RuntimeException("Username cannot be an email address");
        }

        Users user = new Users();

        user.setFullName(request.getFullName());
        user.setUsername(request.getUsername());
        user.setEmail(request.getEmail());
        user.setPassword(encoder.encode(request.getPassword()));
        user.setDescription(request.getDescription());
        user.setTechStacks(request.getTechStacks());
        user.setVerificationCode(generateVerificationCode());
        user.setVerificationCodeExpiresAt(LocalDateTime.now().plusMinutes(5));
        user.setVerified(false);

        Users savedUser = repo.save(user);

        sendEmail(
                savedUser.getEmail(),
                "Verify your DevThing account",
                EmailTemplates.signup(savedUser.getFullName(), savedUser.getVerificationCode())
        );

        return new SignupResponse(
                "Verification code sent to your email",
                savedUser.getEmail()
        );
    }

    public AuthResponse login(LoginRequest request) {

        Users user = repo.getByEmail(request.getEmail())
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (!user.isActive()) {
            throw new RuntimeException("ACCOUNT_DEACTIVATED");
        }

        if (!user.isVerified()) {
            throw new EmailNotVerifiedException();
        }

        authManager.authenticate(
                new UsernamePasswordAuthenticationToken(
                        request.getEmail(),
                        request.getPassword()
                )
        );

        String token        = jwtService.generateToken(user.getUsername());
        String refreshToken = jwtService.generateRefreshToken(user.getUsername());
        long expiresAt      = jwtService.getExpirationTime();

        user.setRefreshToken(refreshToken);
        user.setRefreshTokenExpiresAt(LocalDateTime.now().plusDays(7));
        repo.save(user);

        return AuthResponse.builder()
                .token(token)
                .refreshToken(refreshToken)
                .expiresAt(expiresAt)
                .refreshExpiresAt(jwtService.getRefreshExpiration())
                .user(mapTouserResponse(user))
                .build();
    }

    public void verifyUser(VerifyUserDto input) {

        Users user = repo.findByEmailOrPendingEmail(
                input.getEmail(),
                input.getEmail()
        ).orElseThrow(() ->
                new RuntimeException("User not found"));

        boolean changingEmail = user.getPendingEmail() != null;

        if (user.isVerified() && !changingEmail) {
            throw new RuntimeException("Account is already verified.");
        }

        if (user.getVerificationCode() == null ||
                user.getVerificationCodeExpiresAt() == null) {

            throw new RuntimeException(
                    "Verification code not found. Please request a new one."
            );
        }

        if (user.getVerificationCodeExpiresAt()
                .isBefore(LocalDateTime.now())) {

            throw new RuntimeException(
                    "Verification code has expired."
            );
        }

        if (!user.getVerificationCode()
                .equals(input.getVerificationCode())) {

            throw new RuntimeException(
                    "Invalid verification code."
            );
        }

        if (changingEmail) {
            user.setEmail(user.getPendingEmail());
            user.setPendingEmail(null);
        } else {
            user.setVerified(true);
        }
        user.setVerificationCode(null);
        user.setVerificationCodeExpiresAt(null);

        repo.save(user);
    }

    public void resendVerificationCode(String email) {

        Users user = repo.findByEmailOrPendingEmail(email, email)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (user.getPendingEmail() == null && user.isVerified()) {
            throw new RuntimeException(
                    "Account is already verified."
            );
        }

        user.setVerificationCode(generateVerificationCode());

        user.setVerificationCodeExpiresAt(
                LocalDateTime.now().plusMinutes(5)
        );

        repo.save(user);

        String destination =
                user.getPendingEmail() != null
                        ? user.getPendingEmail()
                        : user.getEmail();

        sendEmail(
                destination,
                "New DevThing verification code",
                EmailTemplates.resendVerification(user.getFullName(), user.getVerificationCode())
        );
    }

    // --------------------------------------------- PROFILE ---------------------------------------------

    public UserResponse getCurrentUser(String username){
        Users user = repo.findByUsername(username);
        return mapTouserResponse(user);
    }

    public UserResponse updateProfile(
            String username,
            UpdateProfileRequest request
    ) {
        Users user = repo.getByUsername(username)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        user.setFullName(request.fullName().trim());
        user.setDescription(request.description().trim());
        user.setTechStacks(request.techStacks());

        Users savedUser = repo.save(user);

        return mapTouserResponse(savedUser);
    }

    @Transactional
    public List<String> updatePinnedBadges(String username, PinnedBadgesRequest request) {
        Users user = repo.getByUsername(username)
                .orElseThrow(() -> new RuntimeException("User not found"));
        List<String> codes = request.codes() == null ? List.of() : request.codes();
        if (codes.size() > 5)
            throw new RuntimeException("You can pin at most 5 badges");
        user.setPinnedBadges(new java.util.ArrayList<>(codes));
        repo.save(user);
        return user.getPinnedBadges();
    }

    public UserResponse getUserById(Long id) {
        Users user = repo.findById(id)
                .orElseThrow(() -> new RuntimeException("User not found"));
        return mapTouserResponse(user);
    }

    // --------------------------------------------- SECURITY — EMAIL & PASSWORD ---------------------------------------------

    public void changeEmail(
            String username,
            ChangeEmailRequest request) {

        Users user = repo.getByUsername(username)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (!encoder.matches(
                request.password(),
                user.getPassword())) {

            throw new RuntimeException("Invalid password");
        }

        if (request.newEmail()
                .equalsIgnoreCase(user.getEmail())) {

            throw new RuntimeException(
                    "New email must be different from current email."
            );
        }

        if (repo.existsByEmail(request.newEmail())) {

            throw new RuntimeException(
                    "Email already exists."
            );
        }

        user.setPendingEmail(request.newEmail());

        user.setVerificationCode(
                generateVerificationCode());

        user.setVerificationCodeExpiresAt(
                LocalDateTime.now().plusMinutes(5));

        repo.save(user);

        sendEmail(
                user.getPendingEmail(),
                "Verify your new DevThing email",
                EmailTemplates.changeEmail(user.getFullName(), user.getPendingEmail(), user.getVerificationCode())
        );
    }

    public void changePassword(String username, ChangePasswordRequest request) {
        Users user = repo.getByUsername(username)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (!encoder.matches(request.oldPassword(), user.getPassword())) {
            throw new RuntimeException("Current password is incorrect");
        }

        if (encoder.matches(request.newPassword(), user.getPassword())) {
            throw new RuntimeException("New password must be different from the current password");
        }

        user.setPassword(encoder.encode(request.newPassword()));

        repo.save(user);

        sendEmail(
                user.getEmail(),
                "Your DevThing password was changed",
                EmailTemplates.passwordChanged(user.getFullName())
        );
    }

    public void forgotPassword(String email) {
        Users user = repo.getByEmail(email)
                .orElseThrow(() -> new RuntimeException("User not found"));

        String code = generateVerificationCode();
        user.setVerificationCode(code);
        user.setVerificationCodeExpiresAt(LocalDateTime.now().plusMinutes(5));
        repo.save(user);

        sendEmail(
                email,
                "Reset your DevThing password",
                EmailTemplates.forgotPassword(user.getFullName(), code)
        );
    }

    public void resetPassword(ForgotPasswordRequest request) {
        Users user = repo.getByEmail(request.email())
                .orElseThrow(()->
                        new RuntimeException("User not found"));

        if (!Objects.equals(request.otp(), user.getVerificationCode())) {
            throw new RuntimeException("Invalid verification code");
        }
        if (user.getVerificationCodeExpiresAt() == null ||
                user.getVerificationCodeExpiresAt().isBefore(LocalDateTime.now())) {
            throw new RuntimeException("Verification code has expired");
        }

        if (encoder.matches(request.newPassword(), user.getPassword())) {
            throw new RuntimeException("New password must be different from the current password");
        }

        user.setPassword(encoder.encode(request.newPassword()));
        user.setVerificationCode(null);
        user.setVerificationCodeExpiresAt(null);

        repo.save(user);

        sendEmail(
                user.getEmail(),
                "Your DevThing password was changed",
                EmailTemplates.passwordChanged(user.getFullName())
        );
    }

    public AuthResponse refreshToken(String refreshToken) {
        Users user = repo.findByRefreshToken(refreshToken)
                .orElseThrow(() -> new RuntimeException("Invalid refresh token"));

        if (user.getRefreshTokenExpiresAt() == null ||
                user.getRefreshTokenExpiresAt().isBefore(LocalDateTime.now())) {
            user.setRefreshToken(null);
            user.setRefreshTokenExpiresAt(null);
            repo.save(user);
            throw new RuntimeException("Refresh token expired. Please login again.");
        }

        if (!jwtService.isRefreshTokenValid(refreshToken, user.getUsername())) {
            throw new RuntimeException("Invalid refresh token");
        }

        String newAccessToken = jwtService.generateToken(user.getUsername());

        return AuthResponse.builder()
                .token(newAccessToken)
                .refreshToken(refreshToken)
                .expiresAt(jwtService.getExpirationTime())
                .refreshExpiresAt(jwtService.getRefreshExpiration())
                .user(mapTouserResponse(user))
                .build();
    }

    // --------------------------------------------- ACCOUNT LIFECYCLE ---------------------------------------------

    public void deactivateAccount(String username, String password) {
        Users user = repo.getByUsername(username)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (!encoder.matches(password, user.getPassword())) {
            throw new RuntimeException("Invalid password");
        }
        user.setActive(false);
        repo.save(user);

        sendEmail(
                user.getEmail(),
                "Your DevThing account has been deactivated",
                EmailTemplates.accountDeactivated(user.getFullName())
        );
    }

    public void reactivateAccount(String email, String password) {
        Users user = repo.getByEmail(email)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (user.isActive()) {
            throw new RuntimeException("Account is already active");
        }

        if (!encoder.matches(password, user.getPassword())) {
            throw new RuntimeException("Invalid password");
        }
        user.setActive(true);
        repo.save(user);
    }

    @Transactional
    public void deleteAccount(String username, String password) {
        Users user = repo.getByUsername(username)
                .orElseThrow(() ->
                        new RuntimeException("User not found"));

        if (!encoder.matches(password, user.getPassword())) {
            throw new RuntimeException("Invalid password");
        }

        sendEmail(
                user.getEmail(),
                "Your DevThing account has been deleted",
                EmailTemplates.accountDeleted(user.getFullName())
        );

        // Clean up this user's upvotes on OTHER people's content
        answerUpvoteRepo.deleteByUserId(user.getId());
        questionUpvoteRepo.deleteByUserId(user.getId());

        // Clean up upvotes ON this user's own questions/answers (from other users)
        for (Question question : questionRepo.findByUserId(user.getId())) {
            for (Answer answer : answerRepo.findByQuestionId(question.getId())) {
                answerUpvoteRepo.deleteByAnswerId(answer.getId());
            }
            questionUpvoteRepo.deleteByQuestionId(question.getId());
        }

        user.getTechStacks().clear();
        user.getPinnedBadges().clear();
        repo.save(user);

        repo.delete(user);
    }

    // --------------------------------------------- INTERNAL UTILITIES ---------------------------------------------

// SMTP GMAIL
    private void sendEmail(String to, String subject, String html) {
        try {
            emailService.sendVerificationEmail(to, subject, html);
        } catch (MessagingException e) {
            throw new RuntimeException("Failed to send email to " + to, e);
        }
    }

    // BREVO MAIL
//    private void sendEmail(String to, String subject, String html) {
//        emailServiceBrevo.sendVerificationEmail(to, subject, html);
//    }

    private String generateVerificationCode(){
        Random random = new Random();
        int code = random.nextInt(900000) + 100000;
        return String.valueOf(code);
    }

    public UserResponse mapTouserResponse(Users user) {
        long questionCount   = questionRepo.countByUserId(user.getId());
        long answerCount     = answerRepo.countByUserId(user.getId());
        long answerUpvotes   = answerRepo.sumUpvotesByUserId(user.getId());
        long questionUpvotes = questionRepo.sumVotesByUserId(user.getId());
        long totalUpvotes    = answerUpvotes + questionUpvotes;

        int questions  = (int) questionCount;
        int answers    = (int) answerCount;
        int upvotes    = (int) totalUpvotes;
        int devAiUsed  = user.getDevAiUsed()  == null ? 0 : user.getDevAiUsed();
        int level      = user.getLevel()      == null ? 1 : user.getLevel();
        LevelTier tier = LevelTierRegistry.forLevel(level);

        List<AchievementDto> achievements =
                achievementService.getAllForUser(user, questions, answers, upvotes, devAiUsed, level);

        return UserResponse.builder()
                .id(user.getId())
                .fullName(user.getFullName())
                .username(user.getUsername())
                .email(user.getEmail())
                .pendingEmail(user.getPendingEmail())
                .description(user.getDescription())
                .subscriptionType(user.getSubscriptionType())
                .devAiUsed(devAiUsed)
                .active(user.isActive())
                .verified(user.isVerified())
                .questions(questions)
                .answers(answers)
                .upvotes(upvotes)
                .memberSince(user.getCreatedAt().toString())
                .techStacks(user.getTechStacks() != null ? user.getTechStacks() : List.of())
                .pinnedBadges(user.getPinnedBadges() != null ? user.getPinnedBadges() : List.of())
                .achievements(achievements)
                .level(level)
                .tierTitle(tier.getTitle())
                .build();
    }
}