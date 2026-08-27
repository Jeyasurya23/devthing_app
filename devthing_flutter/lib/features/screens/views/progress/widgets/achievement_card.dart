import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:devthing/features/screens/views/progress/widgets/achievement_bottom_sheet.dart';
import 'package:flutter/material.dart';

class AchievementCard extends StatefulWidget {
  const AchievementCard({super.key, required this.achievement});

  final AchievementModel achievement;

  @override
  State<AchievementCard> createState() => _AchievementCardState();
}

class _AchievementCardState extends State<AchievementCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final achievement = widget.achievement;
    final color = achievement.unlocked
        ? context.colors.accent
        : context.colors.text3;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () => showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => AchievementBottomSheet(achievement: achievement),
      ),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: _pressed
                ? context.colors.surface2
                : context.colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: achievement.unlocked
                  ? context.colors.accent.withValues(alpha: _pressed ? .5 : .3)
                  : context.colors.border,
              width: .8,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .12),
                  shape: BoxShape.circle,
                ),
                child: Icon(achievement.icon, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            achievement.title,
                            style: AppTypography.body1(context.colors.text1)
                                .copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                        if (achievement.unlocked)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: context.colors.accent.withValues(alpha: .12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.check_circle_rounded,
                                    size: 14, color: context.colors.accent),
                                const SizedBox(width: 4),
                                Text(
                                  'Unlocked',
                                  style: AppTypography.body3(context.colors.accent),
                                ),
                              ],
                            ),
                          )
                        else
                          Icon(Icons.lock_outline_rounded,
                              size: 18, color: context.colors.text3),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      achievement.description,
                      style: AppTypography.body3(context.colors.text2),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: LinearProgressIndicator(
                        value: achievement.progressPercent,
                        minHeight: 6,
                        backgroundColor: context.colors.border,
                        valueColor: AlwaysStoppedAnimation(color),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          achievement.unlocked
                              ? 'Completed'
                              : '${achievement.progress} / ${achievement.target}',
                          style: AppTypography.body3(context.colors.text2),
                        ),
                        Row(
                          children: [
                            Text(
                              '+${achievement.rewardXp} XP',
                              style: AppTypography.body3(color)
                                  .copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 6),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 16,
                              color:achievement.unlocked ? context.colors.accent : context.colors.text3,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}