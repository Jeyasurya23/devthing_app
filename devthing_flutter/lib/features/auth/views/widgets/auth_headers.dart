import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:devthing/common/utils/app_title.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: AppTitle(size: 26),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            title,
            style: AppTypography.heading1(
              context.colors.text1,
            ),
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: AppTypography.body1(
              context.colors.text2,
            ),
          ),
        ),
      ],
    );
  }
}