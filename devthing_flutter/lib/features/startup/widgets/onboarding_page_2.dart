import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(20),
              padding: EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.colors.accentDim,
                border: BoxBorder.fromLTRB(left: BorderSide(color: context.colors.accent,width: 6)),
                borderRadius: BorderRadius.circular(12)
              ),
              child: Column(
                children: [
                  Row(
                    spacing: 6,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        color: context.colors.accent,
                      ),
                      Text(
                        AppStrings.devAI,
                        style: AppTypography.heading3(context.colors.accent),
                      ),
                      const Spacer(),
                      Text(
                        AppStrings.devAISubTitle,
                        style: AppTypography.body1(context.colors.text2),
                      )
                    ],
                  ),
                  const SizedBox(height: 20,),
                  Text(
                    AppStrings.onboarding_2Desc,
                    style: AppTypography.heading2(context.colors.text2),
                  ),
                  const SizedBox(height: 10,),
                  Align(
                    alignment: AlignmentGeometry.topStart,
                    child: Text(
                      AppStrings.onboarding_2SubDesc,
                      style: AppTypography.body2(context.colors.text2),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20,),
            Text(
              AppStrings.onboarding_2Text1,
              style: AppTypography.heading1(context.colors.text1),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                AppStrings.onboarding_2Text2,
                textAlign: TextAlign.center,
                style: AppTypography.body2(context.colors.text2),
              ),
            ),
          ],
        )
      )
    );
  }
}
