import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:flutter/material.dart';

class EmptyQuestions extends StatelessWidget {
  const EmptyQuestions({
    super.key,
    required this.isLoading,
    required this.onRefresh,
  });

  final bool isLoading;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 80, color: context.colors.text3),
          const SizedBox(height: 16),
          Text(AppStrings.noQuestionsFound,
              style: AppTypography.heading3(context.colors.text1)),
          const SizedBox(height: 8),
          Text(AppStrings.noQuestionsFoundSubTitle,
              style: AppTypography.body1(context.colors.text2)),
          const SizedBox(height: 24),
          SizedBox(
            width: 180,
            child: AppButton(
              text: isLoading ? AppStrings.checking : AppStrings.refresh,
              onPressed: onRefresh,
            ),
          ),
        ],
      ),
    );
  }
}