import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_title.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppTitle(size: 48),
            const SizedBox(height: 12),
            Text(
              AppStrings.appTag,
              style: AppTypography.body1(context.colors.text2),
            ),
            const SizedBox(height: 6),
            Text(
              AppStrings.appSubTitle,
              style: AppTypography.body2(context.colors.text3),
            ),
          ],
        ),
      ),
    );
  }
}