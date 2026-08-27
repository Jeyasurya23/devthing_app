import 'package:flutter/material.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/hexagon_badge.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';

void showBadgeDetail(
  BuildContext context,
  AchievementModel achievement, {
  VoidCallback? onRemoveFromFeatured,
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'badge-detail',
    barrierColor: Colors.black.withValues(alpha: 0.55),
    transitionDuration: const Duration(milliseconds: 320),
    transitionBuilder: (ctx, anim, secondaryAnim, child) {
      final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutBack);
      return ScaleTransition(
        scale: Tween<double>(begin: 0.75, end: 1.0).animate(curved),
        child: FadeTransition(
          opacity: anim,
          child: child,
        ),
      );
    },
    pageBuilder: (ctx, _, _) => _BadgeDetailCard(
      achievement: achievement,
      onRemoveFromFeatured: onRemoveFromFeatured,
    ),
  );
}

class _BadgeDetailCard extends StatelessWidget {
  final AchievementModel achievement;
  final VoidCallback? onRemoveFromFeatured;

  const _BadgeDetailCard({
    required this.achievement,
    this.onRemoveFromFeatured,
  });

  Future<void> _confirmRemove(BuildContext context) async {
    if (onRemoveFromFeatured == null) return;
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Featured Badge?'),
        content: const Text(
          'This badge will be removed from your featured row.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      onRemoveFromFeatured!();
      if (context.mounted) Navigator.of(context).pop(); 
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = achievement.color;
    final isUnlocked = achievement.unlocked;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(28),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _LargeHexagonDisplay(achievement: achievement),
                        const SizedBox(height: 24),
                        Text(
                          achievement.title,
                          style: AppTypography.heading3(context.colors.text1)
                              .copyWith(fontWeight: FontWeight.w700),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 8),
                        _CategoryChip(category: achievement.category, color: color),
                        const SizedBox(height: 16),
                        Text(
                          achievement.description,
                          style: AppTypography.body2(context.colors.text2),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        _ProgressSection(achievement: achievement, color: color),
                        const SizedBox(height: 20),
                        _StatsRow(achievement: achievement, color: color),
                        if (isUnlocked && achievement.unlockedAt != null) ...[
                          const SizedBox(height: 16),
                          _UnlockDateBadge(dateStr: achievement.unlockedAt!, color: color,),
                        ],
                        if (onRemoveFromFeatured != null) ...[
                          const SizedBox(height: 20),
                          _RemoveFromFeaturedButton(
                            onTap: () => _confirmRemove(context),
                          ),
                        ],
                        const SizedBox(height: 8),
                      ],
                    ),
                  ),
                  Positioned(
                    top: 14,
                    right: 14,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: context.colors.surface2,
                        ),
                        child: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: context.colors.text2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RemoveFromFeaturedButton extends StatelessWidget {
  final VoidCallback onTap;
  const _RemoveFromFeaturedButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: TextButton.icon(
        onPressed: onTap,
        style: TextButton.styleFrom(
          backgroundColor: context.colors.surface2,
          padding: const EdgeInsets.symmetric(vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        icon: Icon(
          Icons.remove_circle_outline_rounded,
          size: 18,
          color: context.colors.text2,
        ),
        label: Text(
          'Remove from Featured',
          style: AppTypography.body1(
            context.colors.text2,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _LargeHexagonDisplay extends StatelessWidget {
  final AchievementModel achievement;
  const _LargeHexagonDisplay({required this.achievement});

  @override
  Widget build(BuildContext context) {
    final color = achievement.color;
    final isUnlocked = achievement.unlocked;

    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: 118,
          height: 130,
          child: CustomPaint(
            painter: HexagonBorderPainter(
              color: color.withValues(alpha: isUnlocked ? 0.35 : 0.15),
              strokeWidth: 6,
            ),
          ),
        ),
        SizedBox(
          width: 100,
          height: 110,
          child: CustomPaint(
            painter: HexagonBorderPainter(
              color: color.withValues(alpha: isUnlocked ? 0.85 : 0.3),
              strokeWidth: 3,
            ),
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: ClipPath(
                clipper: HexagonClipper(),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: isUnlocked
                        ? RadialGradient(
                            center: const Alignment(-0.3, -0.4),
                            radius: 0.85,
                            colors: [
                              color.withValues(alpha: 0.95),
                              color.withValues(alpha: 0.7),
                              color.withValues(alpha: 0.5),
                            ],
                          )
                        : RadialGradient(
                            colors: [
                              Colors.grey.shade600.withValues(alpha: 0.3),
                              Colors.grey.shade800.withValues(alpha: 0.2),
                            ],
                          ),
                  ),
                  child: Center(
                    child: Icon(
                      isUnlocked ? achievement.icon : Icons.lock_outline_rounded,
                      color: isUnlocked
                          ? Colors.white
                          : Colors.grey.withValues(alpha: 0.5),
                      size: 44,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        if (isUnlocked)
          Positioned(
            top: 2,
            right: 8,
            child: Icon(Icons.auto_awesome_rounded, color: color.withValues(alpha: 0.85), size: 16),
          ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String category;
  final Color color;
  const _CategoryChip({required this.category, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
      ),
      child: Text(
        category.replaceAll('_', ' '),
        style: AppTypography.body1(color).copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ProgressSection extends StatelessWidget {
  final AchievementModel achievement;
  final Color color;
  const _ProgressSection({required this.achievement, required this.color});

  @override
  Widget build(BuildContext context) {
    final pct = achievement.progressPercent;
    final isUnlocked = achievement.unlocked;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Progress',
              style: AppTypography.heading3(context.colors.text1)
                  .copyWith(fontWeight: FontWeight.w500),
            ),
            Text(
              isUnlocked
                  ? 'Completed!'
                  : '${achievement.progress} / ${achievement.target}',
              style: AppTypography.body1(
                isUnlocked ? color : context.colors.text2,
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 8,
            backgroundColor: context.colors.surface2,
            valueColor: AlwaysStoppedAnimation(
              isUnlocked ? color : color.withValues(alpha: 0.5),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  final AchievementModel achievement;
  final Color color;
  const _StatsRow({required this.achievement, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatBox(
            icon: Icons.bolt_rounded,
            label: 'XP Reward',
            value: '+${achievement.rewardXp} XP',
            color: Colors.amber,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatBox(
            icon: Icons.flag_rounded,
            label: 'Remaining',
            value: achievement.unlocked
                ? 'Unlocked ✓'
                : '${achievement.remaining} left',
            color: achievement.unlocked ? Colors.green : color,
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatBox({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: context.colors.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTypography.body1(color)
                .copyWith(fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.body2(context.colors.text2),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _UnlockDateBadge extends StatelessWidget {
  final String dateStr;
  final Color color;
  const _UnlockDateBadge({required this.dateStr, required this.color});

  String _formatDate(String raw) {
    try {
      final dt = DateTime.parse(raw).toLocal();
      const months = [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return 'Unlocked ${months[dt.month]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return 'Unlocked';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.calendar_today_rounded,
          size: 12,
          color: color,
        ),
        const SizedBox(width: 6),
        Text(
          _formatDate(dateStr),
          style: AppTypography.body1(color),
        ),
      ],
    );
  }
}