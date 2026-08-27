package com.devthing.devthing_spring.model.settings;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class PrivacyPolicy {
    private String title;
    private String lastUpdated;
    private String contactEmail;
    private List<PolicySection> sections;
}
