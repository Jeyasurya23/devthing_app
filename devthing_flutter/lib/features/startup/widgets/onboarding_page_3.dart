import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              ActivityCard(
                dotColor: Colors.redAccent,
                title: AppStrings.onboarding_3CardTitle1,
                subtitle: AppStrings.onboarding_3CardSubTitle1,
              ),
              const SizedBox(height: 20),
              ActivityCard(
                dotColor: Colors.amber,
                title: AppStrings.onboarding_3CardTitle2,
                subtitle: AppStrings.onboarding_3CardSubTitle2,
              ),
              const SizedBox(height: 20),
              ActivityCard(
                dotColor: const Color(0xFF5EE9B5),
                title: AppStrings.onboarding_3CardTitle3,
                subtitle: AppStrings.onboarding_3CardSubTitle3,
              ),

              const SizedBox(height: 30),

              Text(
                AppStrings.onboarding_3Title,
                style: AppTypography.heading1(context.colors.text1),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  AppStrings.onboarding_3SubTitle,
                  textAlign: TextAlign.center,
                  style: AppTypography.body2(context.colors.text2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ActivityCard extends StatelessWidget {
  final Color dotColor;
  final String title;
  final String? subtitle;

  const ActivityCard({
    super.key,
    required this.dotColor,
    required this.title,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      decoration: BoxDecoration(
        color: context.colors.accentDim,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(radius: 6, backgroundColor: dotColor),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.heading3(context.colors.text1),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),

                if (subtitle != null) ...[
                  const SizedBox(height: 4),

                  Text(
                    subtitle!,
                    style: AppTypography.body2(context.colors.text2),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
