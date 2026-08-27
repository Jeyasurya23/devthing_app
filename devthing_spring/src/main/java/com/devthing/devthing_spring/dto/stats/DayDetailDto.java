package com.devthing.devthing_spring.dto.stats;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class DayDetailDto {
    private String date;
    private int questions;
    private int answers;
    private int upvotes;
    private int xp;
}