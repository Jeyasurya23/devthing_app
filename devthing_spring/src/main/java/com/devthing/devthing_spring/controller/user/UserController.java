package com.devthing.devthing_spring.controller.user;

import com.devthing.devthing_spring.dto.user.*;
import com.devthing.devthing_spring.service.user.UserService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/auth")
public class UserController {

    @Autowired
    private UserService service;

    // --------------------------------------------- Auth ---------------------------------------------

    @PostMapping("/sign-up")
    private ResponseEntity<SignupResponse> signup(@Valid @RequestBody SignUpRequest request){
        return ResponseEntity.ok(service.signup(request));
    }

    @PostMapping("/login")
    private ResponseEntity<AuthResponse> login(@RequestBody LoginRequest request){
        return ResponseEntity.ok(service.login(request));
    }

    @PostMapping("/verify")
    public ResponseEntity<String> verifyUser(
            @RequestBody VerifyUserDto dto) {

        service.verifyUser(dto);
        return ResponseEntity.ok("Account verified successfully");
    }

    @PostMapping("/resend")
    public ResponseEntity<?> resendVerificationCode(@RequestBody ResendDto request) {
        try {
            service.resendVerificationCode(request.email());
            return ResponseEntity.ok("Verification code sent");
        } catch (RuntimeException e) {
            return ResponseEntity.badRequest().body(e.getMessage());
        }
    }

    // --------------------------------------------- Profile ---------------------------------------------

    @GetMapping("/me")
    public ResponseEntity<UserResponse> authenticatedUser() {

        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        String username = authentication.getName();

        return ResponseEntity.ok(
                service.getCurrentUser(username)
        );
    }

    @PutMapping("/edit-profile")
    public ResponseEntity<UserResponse> updateProfile(
            @Valid @RequestBody UpdateProfileRequest request) {

        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        UserResponse response = service.updateProfile(
                authentication.getName(),
                request
        );

        return ResponseEntity.ok(response);
    }

    @PutMapping("/me/pinned-badges")
    public ResponseEntity<List<String>> updatePinnedBadges(
            @AuthenticationPrincipal UserDetails principal,
            @Valid @RequestBody PinnedBadgesRequest request) {
        return ResponseEntity.ok(
                service.updatePinnedBadges(principal.getUsername(), request)
        );
    }

    @GetMapping("/{id}")
    public UserResponse getUserById(@PathVariable Long id) {
        return service.getUserById(id);
    }

    // --------------------------------------------- Security ---------------------------------------------

    @PatchMapping("/change-email")
    public ResponseEntity<String> changeEmail(
            @RequestBody ChangeEmailRequest request) {

        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        service.changeEmail(
                authentication.getName(),
                request
        );

        return ResponseEntity.ok("Verification code sent.");
    }

    @PatchMapping("/change-password")
    public ResponseEntity<String> changePassword(
            @Valid @RequestBody ChangePasswordRequest request) {

        Authentication authentication = SecurityContextHolder.getContext().getAuthentication();

        service.changePassword(
                authentication.getName(),
                request
        );

        return ResponseEntity.ok("Password Changed Successfully");
    }

    @PostMapping("/forgot-password")
    public ResponseEntity<String> forgotPassword(@RequestBody ForgotPasswordEmailRequest email){
        service.forgotPassword(email.email());

        return ResponseEntity.ok("Code Send Successfully");
    }

    @PostMapping("/reset-password")
    public ResponseEntity<String> resetPassword(@RequestBody ForgotPasswordRequest request){
        service.resetPassword(request);
        return ResponseEntity.ok("Password changed successfully");
    }

    @PostMapping("/refresh-token")
    public ResponseEntity<AuthResponse> refreshToken(
            @RequestBody RefreshTokenRequest request) {
        return ResponseEntity.ok(service.refreshToken(request.refreshToken()));
    }

    // --------------------------------------------- Account Lifecycle ---------------------------------------------

    @PatchMapping("/deactivate")
    public ResponseEntity<String> deactivate(
            @RequestBody ActionRequest request) {
        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        String username = authentication.getName();

        service.deactivateAccount(
                username,
                request.password()
        );
        return ResponseEntity.ok("Account deactivated successfully");
    }

    @PatchMapping("/reactivate")
    public ResponseEntity<String> reactivate(
            @RequestBody ReactivateRequest request) {

        service.reactivateAccount(
                request.email(),
                request.password()
        );

        return ResponseEntity.ok("Account reactivated successfully");
    }

    @DeleteMapping("/delete")
    public ResponseEntity<String> delete(@RequestBody ActionRequest request){
        Authentication authentication =
                SecurityContextHolder.getContext().getAuthentication();

        String username = authentication.getName();
        service.deleteAccount(
                username,
                request.password()
        );
        return ResponseEntity.ok("Account deleted successfully");
    }

}
