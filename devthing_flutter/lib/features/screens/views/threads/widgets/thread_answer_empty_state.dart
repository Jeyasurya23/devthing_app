import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class ThreadAnswerEmptyState extends StatelessWidget {
  const ThreadAnswerEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 36, horizontal: 24),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(Icons.forum_outlined, size: 48, color: context.colors.text3),
          const SizedBox(height: 12),
          Text(
            AppStrings.noAnswersYet,
            style: AppTypography.body1(context.colors.text1)
                .copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.beFirstToAnswer,
            textAlign: TextAlign.center,
            style: AppTypography.body3(context.colors.text2),
          ),
        ],
      ),
    );
  }
}