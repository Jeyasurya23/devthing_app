package com.devthing.devthing_spring.service.settings;

import com.devthing.devthing_spring.model.settings.PolicySection;
import com.devthing.devthing_spring.model.settings.PrivacyPolicy;
import com.devthing.devthing_spring.model.settings.TermsAndConditions;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class SettingsService {

    public PrivacyPolicy privacyPolicy() {
        return new PrivacyPolicy(
                "DevThing Privacy Policy",
                "June 28, 2026",
                "jeyasurya0100@gmail.com",
                List.of(
                        new PolicySection(
                                "1. Information We Collect",
                                "We collect information you provide directly to us, such as when you create an account, post questions, or contact our support. This includes your name, email address, username, and any content you submit.",
                                List.of(
                                        "Account registration data (name, email, username)",
                                        "Content you post (questions, answers, comments)",
                                        "Usage data and interaction logs",
                                        "Device and browser information"
                                ),
                                null
                        ),
                        new PolicySection(
                                "2. How We Use Your Information",
                                "We use the information we collect to provide, maintain, and improve our services, process transactions, send notifications, and personalize your experience on DevThing.",
                                List.of(
                                        "Operate and improve the DevThing platform",
                                        "Send you technical notices and support messages",
                                        "Power AI-assisted answers via DevAI"
                                ),
                                null
                        ),
                        new PolicySection(
                                "3. Data Sharing & Disclosure",
                                "We do not sell, trade, or rent your personal information to third parties.",
                                List.of(
                                        "With your explicit consent",
                                        "To comply with legal obligations",
                                        "With trusted service providers under strict confidentiality"
                                ),
                                null
                        ),
                        new PolicySection(
                                "4. Data Retention & Deletion",
                                "We retain your personal data for as long as your account is active or as needed to provide services.",
                                List.of(),
                                null
                        ),
                        new PolicySection(
                                "5. Contact Us",
                                "If you have any questions about this Privacy Policy, please contact us at privacy@devthing.app.",
                                List.of(),
                                null
                        )
                )
        );
    }

    public TermsAndConditions terms() {
        return new TermsAndConditions(
                "DevThing Terms of Service",
                "January 15, 2026",
                List.of(
                        new PolicySection(
                                "1. Acceptance of Terms",
                                "By accessing or using DevThing, you agree to be bound by these Terms of Service.",
                                List.of(),
                                "normal"
                        ),
                        new PolicySection(
                                "2. User Conduct & Community Rules",
                                "DevThing is a professional developer community.",
                                List.of(
                                        "Harassment, hate speech, or personal attacks",
                                        "Spam, self-promotion, or off-topic content",
                                        "Sharing malicious code or security exploits",
                                        "Impersonating other users or organizations"
                                ),
                                "danger"
                        ),
                        new PolicySection(
                                "3. Intellectual Property",
                                "Content you post on DevThing remains yours.",
                                List.of(),
                                "normal"
                        ),
                        new PolicySection(
                                "4. AI-Generated Content",
                                "DevAI answers are generated by an AI model and are provided for informational purposes only.",
                                List.of(
                                        "AI answers are supplementary and should not replace professional judgment."
                                ),
                                "success"
                        ),
                        new PolicySection(
                                "5. Termination",
                                "DevThing reserves the right to suspend or terminate accounts that violate these Terms.",
                                List.of(),
                                "normal"
                        ),
                        new PolicySection(
                                "6. Changes to Terms",
                                "We may update these Terms from time to time.",
                                List.of(),
                                "normal"
                        )
                )
        );
    }
}