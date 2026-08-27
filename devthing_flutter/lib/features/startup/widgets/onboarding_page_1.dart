import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = [
      Colors.greenAccent,
      Colors.amber,
      Colors.redAccent,
      Colors.blueAccent,
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(20.0),
              padding: EdgeInsets.all(20.0),
              width: double.infinity,
              height: 230,
              decoration: BoxDecoration(
                color: context.colors.accentDim,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: List.generate(3, (index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: CircleAvatar(
                            radius: 5,
                            backgroundColor: index == 0
                                ? context.colors.accent
                                : context.colors.text3,
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      AppStrings.onboarding_1Question,
                      style: AppTypography.body1(context.colors.accent),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      AppStrings.onboarding_1Answer1,
                      style: AppTypography.body3(context.colors.text2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      AppStrings.onboarding_1Answer2,
                      style: AppTypography.body3(context.colors.text2),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              AppStrings.onboarding_1Text1,
              style: AppTypography.heading1(context.colors.text1),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 280,
              child: Text(
                AppStrings.onboarding_1Text2,
                textAlign: TextAlign.center,
                style: AppTypography.body1(context.colors.text2),
              ),
            ),
            const SizedBox(height: 35),
            Center(
              child: SizedBox(
                width: 120,
                height: 40,
                child: Stack(
                  children: List.generate(
                    colors.length,
                    (index) => Positioned(
                      left: index * 24,
                      child: CircleAvatar(
                        radius: 16,
                        backgroundColor: colors[index],
                        child: const Icon(
                          Icons.person,
                          size: 18,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              AppStrings.onboarding_1Text3,
              style: AppTypography.body2(context.colors.text2),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
