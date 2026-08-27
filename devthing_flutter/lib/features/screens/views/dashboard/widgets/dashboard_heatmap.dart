import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/auth/repository/auth_repo.dart';
import 'package:devthing/features/screens/views/dashboard/controller/heatmap_controller.dart';
import 'package:devthing/features/screens/views/dashboard/models/contribution_model.dart';
import 'package:devthing/features/screens/views/dashboard/models/heatmap_day_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_heatmap_calendar/flutter_heatmap_calendar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DashboardHeatmap extends ConsumerWidget {
  const DashboardHeatmap({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final heatmapAsync = ref.watch(heatmapControllerProvider);

    return heatmapAsync.when(
      data: (days) => _HeatmapContent(days: days),
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 60),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
        child: Text(
          'Couldn\'t load activity history',
          style: AppTypography.body2(context.colors.text2),
        ),
      ),
    );
  }
}

class _HeatmapContent extends ConsumerWidget {
  const _HeatmapContent({required this.days});

  final List<HeatmapDayModel> days;

  int get _activeDays => days.length;

  Map<DateTime, int> get _datasets {
    final map = <DateTime, int>{};
    for (final d in days) {
      final dt = d.dateTime;
      map[DateTime(dt.year, dt.month, dt.day)] = d.count;
    }
    return map;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final datasets = _datasets;

    final colors = {
      1: AppColors.success.withValues(alpha: 0.45),
      3: AppColors.darkAccent.withValues(alpha: 0.35),
      5: AppColors.warning,
      8: AppColors.lightAccent,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Activity',
                      style: AppTypography.heading2(context.colors.text1),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Your contribution history this month',
                      style: AppTypography.body3(context.colors.text3),
                    ),
                  ],
                ),
              ),
              _StatChip(
                label: '$_activeDays',
                sublabel: 'days',
                color: AppColors.success,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.colors.border, width: .5),
            ),
            child: Column(
              children: [
                HeatMap(
                  margin: const EdgeInsets.fromLTRB(4, 0, 4, 4),
                  datasets: datasets,
                  colorMode: ColorMode.color,
                  defaultColor: Colors.grey.shade300.withValues(alpha: 0.3),
                  textColor: context.colors.text1,
                  size: 26,
                  showColorTip: false,
                  showText: true,
                  scrollable: true,
                  colorsets: colors,
                  onClick: (date) => _showContributionSheet(context, ref, date),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(
                      Icons.touch_app_outlined,
                      size: 13,
                      color: context.colors.text2,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Tap to explore',
                      style: AppTypography.body3(
                        context.colors.text2,
                      ).copyWith(fontSize: 11),
                    ),
                    const Spacer(),
                    Text(
                      'Less',
                      style: AppTypography.body3(
                        context.colors.text2,
                      ).copyWith(fontSize: 11),
                    ),
                    const SizedBox(width: 6),
                    ...[
                      Colors.grey.shade300.withValues(alpha: 0.5),
                      AppColors.success.withValues(alpha: 0.45),
                      AppColors.darkAccent.withValues(alpha: 0.35),
                      AppColors.warning,
                      AppColors.lightAccent,
                    ].map(
                      (color) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 1.5),
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(2.5),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'More',
                      style: AppTypography.body3(
                        context.colors.text2,
                      ).copyWith(fontSize: 11),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showContributionSheet(
    BuildContext context,
    WidgetRef ref,
    DateTime date,
  ) async {
    final normalized = DateTime(date.year, date.month, date.day);
    final iso = DateFormat('yyyy-MM-dd').format(normalized);

    if (!(_datasets.containsKey(normalized))) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(
                Icons.info_outline,
                size: 16,
                color: context.isDark ? Colors.black : Colors.white,
              ),
              const SizedBox(width: 8),
              Text(
                'No activity on ${DateFormat('MMM d').format(normalized)}',
                style: const TextStyle(fontSize: 13),
              ),
            ],
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(16),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    final result = await ref.read(authRepoProvider).getMyDayDetail(iso);

    result.match(
      (failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Couldn\'t load that day\'s details')),
        );
      },
      (data) {
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          backgroundColor: context.colors.surface,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          builder: (_) => ContributionBottomSheet(date: normalized, data: data),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.sublabel,
    required this.color,
  });

  final String label;
  final String sublabel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.2), width: .5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTypography.heading3(
              color,
            ).copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 3),
          Text(
            sublabel,
            style: AppTypography.body3(
              color.withValues(alpha: 0.7),
            ).copyWith(fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class ContributionBottomSheet extends StatelessWidget {
  const ContributionBottomSheet({
    super.key,
    required this.date,
    required this.data,
  });

  final DateTime date;
  final ContributionData data;

  String get _todayActivity {
    final total = data.questions + data.answers + data.upvotes;

    if (total >= 8) return 'Very High';
    if (total >= 5) return 'High';
    if (total >= 3) return 'Medium';
    if (total >= 1) return 'Low';
    return 'None';
  }

  Color get _todayActivityColor {
    final total = data.questions + data.answers + data.upvotes;

    if (total >= 8) return AppColors.lightAccent;
    if (total >= 5) return AppColors.warning;
    if (total >= 3) return AppColors.darkAccent;
    if (total >= 1) return AppColors.success;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 4, 24, 36),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: context.colors.accentDim,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  DateFormat('MMM d').format(date),
                  style: AppTypography.body3(
                    context.colors.accent,
                  ).copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 10),
              Text(
                DateFormat('EEEE, yyyy').format(date),
                style: AppTypography.body2(context.colors.text2),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 16),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  context.colors.accent.withValues(alpha: 0.15),
                  context.colors.accent.withValues(alpha: 0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: context.colors.accent.withValues(alpha: 0.2),
                width: .5,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.workspace_premium_rounded,
                  color: context.colors.accent,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '+${data.xp} XP earned',
                      style: AppTypography.heading2(context.colors.accent),
                    ),
                    Text(
                      'Great work on this day!',
                      style: AppTypography.body3(
                        context.colors.accent.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.4,
            children: [
              _GridItem(
                icon: Icons.help_outline_rounded,
                label: 'Questions',
                value: '${data.questions}',
                color: Colors.blue,
              ),
              _GridItem(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Answers',
                value: '${data.answers}',
                color: Colors.green,
              ),
              _GridItem(
                icon: Icons.thumb_up_alt_outlined,
                label: 'Upvotes',
                value: '${data.upvotes}',
                color: Colors.orange,
              ),
              _GridItem(
                icon: Icons.local_fire_department_rounded,
                label: 'Today\'s Activity',
                value: _todayActivity,
                color: _todayActivityColor,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _GridItem extends StatelessWidget {
  const _GridItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.15), width: .5),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  style: AppTypography.heading3(
                    context.colors.text1,
                  ).copyWith(fontWeight: FontWeight.w700),
                ),
                Text(
                  label,
                  style: AppTypography.body3(
                    context.colors.text3,
                  ).copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
