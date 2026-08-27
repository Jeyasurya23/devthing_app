package com.devthing.devthing_spring.service.ai;

import com.devthing.devthing_spring.dto.gemini.GeminiRequest;
import com.devthing.devthing_spring.dto.gemini.GeminiResponse;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;
import org.springframework.web.reactive.function.client.WebClient;

@Component
public class GeminiClient {

    private final WebClient geminiWebClient;

    @Value("${gemini.api.key}")
    private String apiKey;

    @Value("${gemini.model}")
    private String model;

    public GeminiClient(WebClient geminiWebClient) {
        this.geminiWebClient = geminiWebClient;
    }

    public String getAnswer(String title, String description) {
        String prompt = "Question title: " + title +
                "\nQuestion details: " + description +
                "\n\nProvide a clear, helpful, and concise answer for a developer community Q&A platform.";

        GeminiRequest request = new GeminiRequest(prompt);

        GeminiResponse response = geminiWebClient.post()
                .uri(uriBuilder -> uriBuilder
                        .path("/models/{model}:generateContent")
                        .queryParam("key", apiKey)
                        .build(model))
                .bodyValue(request)
                .retrieve()
                .bodyToMono(GeminiResponse.class)
                .block();

        return response != null ? response.extractText() : "AI answer unavailable right now.";
    }
}