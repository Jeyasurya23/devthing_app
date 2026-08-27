// package com.devthing.devthing_spring.service.user;

// import org.springframework.beans.factory.annotation.Value;
// import org.springframework.http.HttpHeaders;
// import org.springframework.http.MediaType;
// import org.springframework.scheduling.annotation.Async;
// import org.springframework.stereotype.Service;
// import org.springframework.web.client.RestClient;

// import java.util.Map;

// @Service
// public class EmailServiceBrevo {

//     @Value("${brevo.api.key}")
//     private String apiKey;

//     @Value("${brevo.from.email}")
//     private String fromEmail;

//     @Value("${brevo.from.name}")
//     private String fromName;

//     private final RestClient restClient = RestClient.create("https://api.brevo.com");

//     @Async("emailExecutor")
//     public void sendVerificationEmail(String to, String subject, String html) {
//         try {
//             restClient.post()
//                     .uri("/v3/smtp/email")
//                     .header("api-key", apiKey)
//                     .contentType(MediaType.APPLICATION_JSON)
//                     .body(Map.of(
//                             "sender", Map.of("name", fromName, "email", fromEmail),
//                             "to", new Object[]{ Map.of("email", to) },
//                             "subject", subject,
//                             "htmlContent", html
//                     ))
//                     .retrieve()
//                     .toBodilessEntity();
//         } catch (Exception e) {
//             System.err.println("Failed to send email to " + to + ": " + e.getMessage());
//         }
//     }
// }
