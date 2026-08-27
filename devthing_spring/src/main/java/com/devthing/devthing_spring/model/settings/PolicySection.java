package com.devthing.devthing_spring.model.settings;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PolicySection {
    private String title;
    private String content;
    private List<String> points;
    private String type;
}
