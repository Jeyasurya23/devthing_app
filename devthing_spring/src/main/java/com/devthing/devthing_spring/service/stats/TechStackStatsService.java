package com.devthing.devthing_spring.service.stats;

import com.devthing.devthing_spring.dto.stats.TechStackDto;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Service
public class TechStackStatsService {

    @Autowired
    private QuestionRepo questionRepo;

    public List<TechStackDto> getTechStacksForUser(Long userId) {
        Map<String, Integer> counts = new LinkedHashMap<>();

        for (Object[] row : questionRepo.countTagsForPostedQuestions(userId)) {
            String tag = (String) row[0];
            int count = ((Number) row[1]).intValue();
            counts.merge(tag, count, Integer::sum);
        }

        for (Object[] row : questionRepo.countTagsForAnsweredQuestions(userId)) {
            String tag = (String) row[0];
            int count = ((Number) row[1]).intValue();
            counts.merge(tag, count, Integer::sum);
        }

        return counts.entrySet().stream()
                .map(e -> TechStackDto.builder().name(e.getKey()).contributions(e.getValue()).build())
                .sorted((a, b) -> b.getContributions() - a.getContributions())
                .limit(8)
                .toList();
    }
}