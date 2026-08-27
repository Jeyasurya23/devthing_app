package com.devthing.devthing_spring.dto.stats;

import lombok.Builder;
import lombok.Data;

@Data
@Builder
public class TechStackDto {
    private String name;
    private int contributions;
}