import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class DevAiDetails extends StatelessWidget {
  const DevAiDetails({
    super.key,
    required this.devAiLimit,
    required this.devAiUsed,
    required this.canUseDevAi,
  });

  final int devAiLimit;
  final int devAiUsed;
  final bool canUseDevAi;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_awesome, color: context.colors.accent, size: 18),
            const SizedBox(width: 4),
            Text(
              AppStrings.devAI,
              style: AppTypography.body1(context.colors.accent),
            ),
            const SizedBox(width: 6),
            Text(
              AppStrings.usesRemaining,
              style: AppTypography.body2(context.colors.text2),
            ),
            const SizedBox(width: 4),
            Text(
              '${devAiLimit - devAiUsed}',
              style: AppTypography.body1(
                canUseDevAi ? context.colors.accent : AppColors.error,
              ),
            ),
          ],
        ),
        Text(
          AppStrings.toggleSubTitle,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: context.colors.text2,
          ),
        ),
      ],
    );
  }
}
