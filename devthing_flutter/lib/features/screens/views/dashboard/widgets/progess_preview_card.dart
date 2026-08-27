import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/models/xp_model.dart';
import 'package:flutter/material.dart';

class ProgressPreviewCard extends StatelessWidget {
  const ProgressPreviewCard({
    super.key,
    required this.xp,
    required this.unlockedCount,
    required this.totalCount,
    required this.onTap,
  });

  final XpModel xp;
  final int unlockedCount;
  final int totalCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = xp.tierColor;
    final title = xp.tierTitle;
    final icon = xp.tierIcon;
    final requiredXp = xp.requiredXpForNextLevel;
    final progress = xp.progress;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Progress',
            style: AppTypography.heading2(context.colors.text1),
          ),
          Text(
            'Tap to view your level & achievements.',
            style: AppTypography.body3(context.colors.text3),
          ),
          const SizedBox(height: 12),
          GestureDetector(
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: context.colors.surface,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: context.colors.border, width: .5),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: .12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(icon, size: 28, color: color),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              style: AppTypography.heading3(
                                context.colors.text1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Level ${xp.level} · ${xp.xp} XP',
                              style: AppTypography.body3(context.colors.text2),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.accentDim,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '🏅 $unlockedCount / $totalCount',
                          style: AppTypography.body3(
                            context.colors.accent,
                          ).copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(30),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      backgroundColor: context.colors.border,
                      valueColor: AlwaysStoppedAnimation(color),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${xp.xp} / $requiredXp XP',
                        style: AppTypography.body3(context.colors.text2),
                      ),
                      Row(
                        children: [
                          Text(
                            'View Progress',
                            style: AppTypography.body3(context.colors.accent),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 16,
                            color: context.colors.accent,
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
