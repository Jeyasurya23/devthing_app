package com.devthing.devthing_spring.service.stats;

import com.devthing.devthing_spring.constants.XpConstants;
import com.devthing.devthing_spring.dto.stats.DailyActivityDto;
import com.devthing.devthing_spring.dto.stats.DayDetailDto;
import com.devthing.devthing_spring.dto.stats.HeatmapDayDto;
import com.devthing.devthing_spring.repo.question.AnswerRepo;
import com.devthing.devthing_spring.repo.question.AnswerUpvoteRepo;
import com.devthing.devthing_spring.repo.question.QuestionRepo;
import com.devthing.devthing_spring.repo.question.QuestionUpvoteRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.time.format.TextStyle;
import java.util.*;

@Service
public class ActivityStatsService {

    @Autowired private QuestionRepo questionRepo;
    @Autowired private AnswerRepo answerRepo;
    @Autowired private QuestionUpvoteRepo questionUpvoteRepo;
    @Autowired private AnswerUpvoteRepo answerUpvoteRepo;

    // ──────────────── Weekly Activity (last 7 days) ────────────────

    public List<DailyActivityDto> getWeeklyActivity(Long userId) {
        LocalDate today = LocalDate.now();
        LocalDate startDate = today.minusDays(6);
        LocalDateTime since = startDate.atStartOfDay();

        Map<LocalDate, Integer> questions = toDateCountMap(questionRepo.countQuestionsByDaySince(userId, since));
        Map<LocalDate, Integer> answers = toDateCountMap(answerRepo.countAnswersByDaySince(userId, since));
        Map<LocalDate, Integer> upvotes = mergeMaps(
                toDateCountMap(questionUpvoteRepo.countUpvotesReceivedByDaySince(userId, since)),
                toDateCountMap(answerUpvoteRepo.countUpvotesReceivedByDaySince(userId, since))
        );

        List<DailyActivityDto> result = new ArrayList<>();
        for (int i = 0; i < 7; i++) {
            LocalDate date = startDate.plusDays(i);
            result.add(DailyActivityDto.builder()
                    .date(date.toString())
                    .day(date.getDayOfWeek().getDisplayName(TextStyle.SHORT, Locale.ENGLISH))
                    .questions(questions.getOrDefault(date, 0))
                    .answers(answers.getOrDefault(date, 0))
                    .upvotes(upvotes.getOrDefault(date, 0))
                    .build());
        }
        return result;
    }

    // ──────────────── Heatmap (given month) ────────────────

    public List<HeatmapDayDto> getHeatmap(Long userId, int year, int month) {
        YearMonth ym = YearMonth.of(year, month);
        LocalDateTime since = ym.atDay(1).atStartOfDay();
        LocalDateTime until = ym.atEndOfMonth().atTime(23, 59, 59);

        Map<LocalDate, Integer> questions = toDateCountMap(questionRepo.countQuestionsByDaySince(userId, since));
        Map<LocalDate, Integer> answers = toDateCountMap(answerRepo.countAnswersByDaySince(userId, since));
        Map<LocalDate, Integer> upvotes = mergeMaps(
                toDateCountMap(questionUpvoteRepo.countUpvotesReceivedByDaySince(userId, since)),
                toDateCountMap(answerUpvoteRepo.countUpvotesReceivedByDaySince(userId, since))
        );

        List<HeatmapDayDto> result = new ArrayList<>();
        Set<LocalDate> allDates = new TreeSet<>();
        allDates.addAll(questions.keySet());
        allDates.addAll(answers.keySet());
        allDates.addAll(upvotes.keySet());

        for (LocalDate date : allDates) {
            if (date.isAfter(until.toLocalDate())) continue;
            int total = questions.getOrDefault(date, 0)
                    + answers.getOrDefault(date, 0)
                    + upvotes.getOrDefault(date, 0);
            if (total > 0) {
                result.add(HeatmapDayDto.builder().date(date.toString()).count(total).build());
            }
        }
        return result;
    }

    public DayDetailDto getDayDetail(Long userId, LocalDate date) {
        LocalDateTime since = date.atStartOfDay();

        int q = toDateCountMap(questionRepo.countQuestionsByDaySince(userId, since)).getOrDefault(date, 0);
        int a = toDateCountMap(answerRepo.countAnswersByDaySince(userId, since)).getOrDefault(date, 0);
        int u = mergeMaps(
                toDateCountMap(questionUpvoteRepo.countUpvotesReceivedByDaySince(userId, since)),
                toDateCountMap(answerUpvoteRepo.countUpvotesReceivedByDaySince(userId, since))
        ).getOrDefault(date, 0);

        int xp = (q * XpConstants.XP_PER_QUESTION)
                + (a * XpConstants.XP_PER_ANSWER)
                + (u * XpConstants.XP_PER_UPVOTE_RECEIVED);

        return DayDetailDto.builder()
                .date(date.toString())
                .questions(q)
                .answers(a)
                .upvotes(u)
                .xp(xp)
                .build();
    }

    // ──────────────── Helpers ────────────────

    private Map<LocalDate, Integer> toDateCountMap(List<Object[]> rows) {
        Map<LocalDate, Integer> map = new HashMap<>();

        for (Object[] row : rows) {
            Object dateObj = row[0];

            LocalDate date;

            if (dateObj instanceof LocalDate localDate) {
                date = localDate;
            } else if (dateObj instanceof java.sql.Date sqlDate) {
                date = sqlDate.toLocalDate();
            } else if (dateObj instanceof java.sql.Timestamp timestamp) {
                date = timestamp.toLocalDateTime().toLocalDate();
            } else if (dateObj instanceof LocalDateTime localDateTime) {
                date = localDateTime.toLocalDate();
            } else {
                throw new IllegalStateException(
                        "Unsupported date type: " + dateObj.getClass().getName());
            }

            int count = ((Number) row[1]).intValue();
            map.put(date, count);
        }
        return map;
    }

    private Map<LocalDate, Integer> mergeMaps(Map<LocalDate, Integer> a, Map<LocalDate, Integer> b) {
        Map<LocalDate, Integer> merged = new HashMap<>(a);
        b.forEach((k, v) -> merged.merge(k, v, Integer::sum));
        return merged;
    }
}