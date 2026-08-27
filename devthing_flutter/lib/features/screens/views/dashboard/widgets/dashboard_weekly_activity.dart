import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/controller/weekly_activity_controller.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/activity_chart.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/activity_filter_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum ActivityType { questions, answers, upvotes }

class DashboardWeeklyActivity extends ConsumerStatefulWidget {
  const DashboardWeeklyActivity({super.key});

  @override
  ConsumerState<DashboardWeeklyActivity> createState() =>
      _DashboardWeeklyActivityState();
}

class _DashboardWeeklyActivityState extends ConsumerState<DashboardWeeklyActivity> {
  ActivityType selected = ActivityType.questions;

  @override
  Widget build(BuildContext context) {
    final weeklyAsync = ref.watch(weeklyActivityControllerProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Activity', style: AppTypography.heading2(context.colors.text1)),
          const SizedBox(height: 4),
          Text(
            'Track your progress over the last 7 days.',
            style: AppTypography.body2(context.colors.text2),
          ),
          const SizedBox(height: 16),
          Center(
            child: Wrap(
              spacing: 8,
              children: [
                ActivityFilterChip(
                  label: 'Questions',
                  selected: selected == ActivityType.questions,
                  onTap: () => setState(() => selected = ActivityType.questions),
                ),
                ActivityFilterChip(
                  label: 'Answers',
                  selected: selected == ActivityType.answers,
                  onTap: () => setState(() => selected = ActivityType.answers),
                ),
                ActivityFilterChip(
                  label: 'Upvotes',
                  selected: selected == ActivityType.upvotes,
                  onTap: () => setState(() => selected = ActivityType.upvotes),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                weeklyAsync.when(
                  data: (weeklyActivity) {
                    if (weeklyActivity.isEmpty) {
                      return const SizedBox(
                        height: 240,
                        child: Center(child: Text('No activity yet this week')),
                      );
                    }
                    List<double> values;
                    switch (selected) {
                      case ActivityType.questions:
                        values = weeklyActivity.map((e) => e.questions.toDouble()).toList();
                        break;
                      case ActivityType.answers:
                        values = weeklyActivity.map((e) => e.answers.toDouble()).toList();
                        break;
                      case ActivityType.upvotes:
                        values = weeklyActivity.map((e) => e.upvotes.toDouble()).toList();
                        break;
                    }
                    return ActivityChart(
                      values: values,
                      labels: weeklyActivity.map((e) => e.day).toList(),
                    );
                  },
                  loading: () => const SizedBox(
                    height: 240,
                    child: Center(child: CircularProgressIndicator()),
                  ),
                  error: (_, _) => SizedBox(
                    height: 240,
                    child: Center(
                      child: Text(
                        'Couldn\'t load activity',
                        style: AppTypography.body2(context.colors.text2),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}