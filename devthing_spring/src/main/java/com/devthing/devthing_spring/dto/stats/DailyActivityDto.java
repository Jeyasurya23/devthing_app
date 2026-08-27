package com.devthing.devthing_spring.dto.stats;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class DailyActivityDto {
    private String date;
    private String day;
    private int questions;
    private int answers;
    private int upvotes;
}