import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/streak_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardStats extends ConsumerWidget {
  const DashboardStats({
    super.key,
    required this.questions,
    required this.answers,
    required this.upvotes,
    required this.devAiUsed,
    required this.devAiTotal,
  });

  final int questions;
  final int answers;
  final int upvotes;
  final int devAiUsed;
  final int devAiTotal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final myQuestionsState = ref.watch(getMyQuestionsControllerProvider);
    final answeredQuestionsState =
        ref.watch(getAnsweredQuestionsControllerProvider);

    final questionDates = myQuestionsState.whenOrNull(
          data: (list) => list?.map((q) => q.createdAt).toList() ?? [],
        ) ??
        [];

    final answerDates = answeredQuestionsState.whenOrNull(
          data: (list) =>
              list
                  ?.expand((q) => q.answerList)
                  .map((a) => a.createdAt)
                  .toList() ??
              [],
        ) ??
        [];

    final streak = StreakHelper.calculateStreak(
      questionDates: questionDates,
      answerDates: answerDates,
    );

    final isLoadingStreak =
        myQuestionsState.isLoading || answeredQuestionsState.isLoading;

    final streakColor = streak > 0 ? Colors.deepOrange : context.colors.text3;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Developer Insights',
            style: AppTypography.heading2(context.colors.text1),
          ),
          Text(
            'A snapshot of your contributions and activity.',
            style: AppTypography.body3(context.colors.text3),
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              _StatCard(
                label: 'Questions',
                value: '$questions',
                sub: 'Questions posted',
                icon: Icons.help_outline_rounded,
                iconColor: isDark
                    ? AppColors.darkAccent
                    : const Color(0xFF7C3AED),
                iconBg:
                    const Color(0xFF7C3AED).withValues(alpha: 0.12),
              ),
              _StatCard(
                label: 'Answers',
                value: '$answers',
                sub: 'Answers shared',
                icon: Icons.check_circle_outline_rounded,
                iconColor:
                    isDark ? AppColors.darkAccent : AppColors.success,
                iconBg: AppColors.success.withValues(alpha: 0.12),
              ),
              _StatCard(
                label: 'Upvotes',
                value: '$upvotes',
                sub: 'Community upvotes',
                icon: Icons.arrow_upward_rounded,
                iconColor: AppColors.warning,
                iconBg: AppColors.warning.withValues(alpha: 0.12),
              ),
              _StatCard(
                label: 'Streak',
                value: isLoadingStreak ? '—' : '$streak',
                valueSuffix: isLoadingStreak ? null : ' days',
                sub: isLoadingStreak
                    ? 'Calculating...'
                    : StreakHelper.getStreakMessage(streak),
                icon: Icons.local_fire_department_rounded,
                iconColor: streakColor,
                iconBg: streakColor.withValues(alpha: 0.12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.sub,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    this.valueSuffix,
  });

  final String label;
  final String value;
  final String? valueSuffix;
  final String sub;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.border, width: 0.5),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label.toUpperCase(),
                style: AppTypography.body3(context.colors.text2).copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 16),
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    value,
                    style: AppTypography.heading1(context.colors.text1)
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                  if (valueSuffix != null)
                    Text(
                      valueSuffix!,
                      style: AppTypography.body2(context.colors.text2),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                style: AppTypography.body3(context.colors.text2),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ],
      ),
    );
  }
}