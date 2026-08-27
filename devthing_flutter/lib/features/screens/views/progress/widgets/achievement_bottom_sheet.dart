import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AchievementBottomSheet extends StatelessWidget {
  const AchievementBottomSheet({super.key, required this.achievement});

  final AchievementModel achievement;

  @override
  Widget build(BuildContext context) {
    final color = achievement.unlocked
        ? context.colors.accent
        : context.colors.text3;

    return Container(
      decoration: BoxDecoration(
        color: context.colors.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: context.colors.border,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 28),
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .12),
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: .3), width: 2),
            ),
            child: Icon(achievement.icon, size: 40, color: color),
          ),
          const SizedBox(height: 16),
          Text(
            achievement.title,
            style: AppTypography.heading2(context.colors.text1),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          if (achievement.unlocked) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: .12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '🎉 Congratulations!',
                style: AppTypography.body1(
                  color,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              achievement.description,
              style: AppTypography.body2(context.colors.text2),
              textAlign: TextAlign.center,
            ),
          ] else ...[
            Text(
              '${achievement.progress} / ${achievement.target}',
              style: AppTypography.heading3(context.colors.text2),
            ),
            const SizedBox(height: 6),
            Text(
              '${achievement.remaining} more needed.',
              style: AppTypography.body2(context.colors.text2),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),

            ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: LinearProgressIndicator(
                value: achievement.progressPercent,
                minHeight: 10,
                backgroundColor: context.colors.border,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ],

          const SizedBox(height: 24),

          // ── Reward ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: .2)),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: .15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.bolt_rounded, color: color, size: 22),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reward',
                      style: AppTypography.body3(context.colors.text2),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '+${achievement.rewardXp} XP',
                      style: AppTypography.heading3(color),
                    ),
                  ],
                ),
              ],
            ),
          ),

          if (achievement.unlocked && achievement.unlockedAt != null) ...[
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: context.colors.accent,
                ),
                const SizedBox(width: 6),
                Text(
                  DateFormat(
                    'h a dd MMM yyyy',
                  ).format(DateTime.parse(achievement.unlockedAt!).toLocal()),
                  style: AppTypography.body3(context.colors.accent),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
