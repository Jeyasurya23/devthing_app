package com.devthing.devthing_spring.dto.gemini;

import lombok.Data;
import java.util.List;

@Data
public class GeminiResponse {

    private List<Candidate> candidates;

    public String extractText() {
        if (candidates == null || candidates.isEmpty()) {
            return "No answer generated.";
        }
        Candidate first = candidates.get(0);
        if (first.getContent() == null || first.getContent().getParts().isEmpty()) {
            return "No answer generated.";
        }
        return first.getContent().getParts().get(0).getText();
    }

    @Data
    public static class Candidate {
        private Content content;
    }

    @Data
    public static class Content {
        private List<Part> parts;
    }

    @Data
    public static class Part {
        private String text;
    }
}