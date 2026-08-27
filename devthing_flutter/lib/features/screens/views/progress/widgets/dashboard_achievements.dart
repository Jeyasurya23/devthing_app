import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/progress/controller/achievements_controller.dart';
import 'package:devthing/features/screens/views/progress/widgets/achievement_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardAchievements extends ConsumerWidget {
  const DashboardAchievements({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievementsAsync = ref.watch(achievementsControllerProvider);

    return achievementsAsync.when(
      data: (achievements) {
        if (achievements.isEmpty) return const SizedBox();

        final unlocked = achievements.where((a) => a.unlocked).toList();
        final locked = achievements.where((a) => !a.unlocked).toList();
        final sorted = [...unlocked, ...locked];

        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Achievements',
                          style: AppTypography.heading2(context.colors.text1),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Unlock badges as you contribute.',
                          style: AppTypography.body2(context.colors.text2),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: context.colors.accentDim,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${unlocked.length} / ${achievements.length}',
                      style: AppTypography.body2(context.colors.accent)
                          .copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ...sorted.map((a) => AchievementCard(achievement: a)),
            ],
          ),
        );
      },
      loading: () => const Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => const SizedBox(),
    );
  }
}