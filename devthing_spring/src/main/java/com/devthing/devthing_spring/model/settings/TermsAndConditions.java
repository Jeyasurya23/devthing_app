package com.devthing.devthing_spring.model.settings;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class TermsAndConditions {
    private String title;
    private String lastUpdated;
    private List<PolicySection> sections;
}
