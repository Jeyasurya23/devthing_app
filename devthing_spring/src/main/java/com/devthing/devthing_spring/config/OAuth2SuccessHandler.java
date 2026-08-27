package com.devthing.devthing_spring.config;

import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.user.UserRepo;
import com.devthing.devthing_spring.service.user.JWTService;
import com.devthing.devthing_spring.service.user.UserService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.oauth2.client.authentication.OAuth2AuthenticationToken;
import org.springframework.security.oauth2.core.user.OAuth2User;
import org.springframework.security.web.authentication.SimpleUrlAuthenticationSuccessHandler;
import org.springframework.stereotype.Component;
import org.springframework.web.util.UriComponentsBuilder;

import java.io.IOException;
import java.util.ArrayList;

@Component
public class OAuth2SuccessHandler extends SimpleUrlAuthenticationSuccessHandler {

    @Autowired private UserRepo repo;
    @Autowired private JWTService jwtService;
    @Autowired private UserService userService;

    @Override
    public void onAuthenticationSuccess(
            HttpServletRequest request,
            HttpServletResponse response,
            Authentication authentication) throws IOException {

        OAuth2User oAuth2User = (OAuth2User) authentication.getPrincipal();

        String email    = oAuth2User.getAttribute("email");
        String fullName = oAuth2User.getAttribute("name");
        String provider = extractProvider(authentication);

        // Auto-create or fetch existing user
        Users user = repo.getByEmail(email).orElseGet(() -> {
            Users newUser = new Users();
            newUser.setEmail(email);
            newUser.setFullName(fullName != null ? fullName : "DevThing User");
            newUser.setUsername(generateUsername(email));
            newUser.setPassword("");
            newUser.setDescription("");
            newUser.setTechStacks(new ArrayList<>());
            newUser.setVerified(true);
            newUser.setActive(true);
            return repo.save(newUser);
        });

        // Issue JWT
        String token = jwtService.generateToken(user.getUsername());

        // Build redirect with token only — Flutter will call /me
        // This keeps the URL short and secure
        String redirectUrl = UriComponentsBuilder
                .fromUriString("devthing://oauth")
                .queryParam("token", token)
                .queryParam("provider", provider)
                .build()
                .toUriString();

        getRedirectStrategy().sendRedirect(request, response, redirectUrl);
    }

    private String extractProvider(Authentication authentication) {
        OAuth2AuthenticationToken token = (OAuth2AuthenticationToken) authentication;
        return token.getAuthorizedClientRegistrationId(); // "google" or "github"
    }

    private String generateUsername(String email) {
        String base = email.split("@")[0].replaceAll("[^a-zA-Z0-9_]", "_");
        String username = base;
        int i = 1;
        while (repo.existsByUsername(username)) {
            username = base + i++;
        }
        return username;
    }
}
