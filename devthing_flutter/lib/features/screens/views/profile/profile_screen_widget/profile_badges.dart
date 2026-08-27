import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/badge_details_overlay.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/hexagon_badge.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProfileBadges extends ConsumerWidget {
  final bool isOwnProfile;
  final User user;

  const ProfileBadges({
    super.key,
    this.isOwnProfile = true,
    required this.user,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final achievements = user.achievements;

    if (achievements.isEmpty) {
      // Wrapped in a scrollable sliver so pull-to-refresh still works
      // even when there are no badges yet.
      return CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyBadgesState(),
          ),
        ],
      );
    }

    final unlocked = achievements.where((a) => a.unlocked).toList();
    final locked = achievements.where((a) => !a.unlocked).toList();

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(child: const SizedBox(height: 8)),

        if (unlocked.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: _SectionHeader(
              icon: Icons.lock_open_rounded,
              label: 'Unlocked - ',
              value: '${unlocked.length}',
              color: context.colors.text1,
              color2: context.colors.accent,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            sliver: _BadgesGrid(badges: unlocked, isLocked: false),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 20)),
        ],

        if (locked.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: _SectionHeader(
              icon: Icons.lock_outline_rounded,
              label: 'Locked - ',
              value: '${locked.length}',
              color: context.colors.text2,
              color2: context.colors.text2,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            sliver: _BadgesGrid(badges: locked, isLocked: true),
          ),
          SliverToBoxAdapter(child: const SizedBox(height: 24)),
        ],
      ],
    );
  }
}

class _BadgesGrid extends StatelessWidget {
  final List<AchievementModel> badges;
  final bool isLocked;

  const _BadgesGrid({required this.badges, required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return SliverGrid(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        mainAxisSpacing: 16,
        crossAxisSpacing: 4,
        childAspectRatio: 0.72,
      ),
      delegate: SliverChildBuilderDelegate(
        (ctx, i) => _GridBadgeItem(achievement: badges[i], isLocked: isLocked),
        childCount: badges.length,
      ),
    );
  }
}

class _GridBadgeItem extends StatelessWidget {
  final AchievementModel achievement;
  final bool isLocked;

  const _GridBadgeItem({required this.achievement, required this.isLocked});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => showBadgeDetail(context, achievement),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          HexagonBadge(
            variant: isLocked
                ? HexagonBadgeVariant.locked
                : HexagonBadgeVariant.unlocked,
            icon: achievement.icon,
            badgeColor: achievement.color,
            size: 52,
          ),
          const SizedBox(height: 5),
          SizedBox(
            width: 80,
            child: Text(
              achievement.title,
              style: AppTypography.body1(
                isLocked
                    ? context.colors.text2.withValues(alpha: 0.45)
                    : context.colors.text1.withValues(alpha: 0.65),
              ).copyWith(fontSize: 10),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (!isLocked) ...[
            const SizedBox(height: 3),
            Container(
              width: 24,
              height: 3,
              decoration: BoxDecoration(
                color: achievement.color,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  final Color color2;

  const _SectionHeader({
    required this.icon,
    required this.label,
    required this.color,
    required this.value,
    required this.color2,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 2),
      child: Row(
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTypography.body1(
              color,
            ).copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.3),
          ),
          Text(
            value,
            style: AppTypography.body1(
              color2,
            ).copyWith(fontWeight: FontWeight.w600, fontSize: 16),
          ),
        ],
      ),
    );
  }
}

class _EmptyBadgesState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.emoji_events_outlined,
            size: 56,
            color: context.colors.text2.withValues(alpha: 0.4),
          ),
          const SizedBox(height: 16),
          Text(
            'No badges yet',
            style: AppTypography.heading3(context.colors.text1),
          ),
          const SizedBox(height: 8),
          Text(
            'Ask questions, give answers\nand level up to earn badges.',
            style: AppTypography.body2(context.colors.text2),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
