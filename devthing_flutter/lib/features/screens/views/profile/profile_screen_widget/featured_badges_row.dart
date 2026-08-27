import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/profile/controller/preferred_badges_provider.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/badge_details_overlay.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/badge_picker_sheet.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/hexagon_badge.dart';
import 'package:devthing/features/screens/views/progress/controller/achievements_controller.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const int maxFeaturedBadges = 5;

class FeaturedBadgesRow extends ConsumerWidget {
  final bool isOwnProfile;
  final List<String>? externalPinnedCodes;
  final List<AchievementModel>? externalAchievements;

  const FeaturedBadgesRow({
    super.key,
    required this.isOwnProfile,
    this.externalPinnedCodes,
    this.externalAchievements,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (isOwnProfile) {
      return _OwnFeaturedBadges();
    }
    return _ViewerFeaturedBadges(
      pinnedCodes: externalPinnedCodes ?? [],
      externalAchievements: externalAchievements,
    );
  }
}

class _OwnFeaturedBadges extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pinnedAsync = ref.watch(preferredBadgesProvider);
    final achievementsAsync = ref.watch(achievementsControllerProvider);

    return pinnedAsync.when(
      loading: () => _FeaturedSectionShell(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            maxFeaturedBadges,
            (_) => _SlotPadding(
              child: HexagonBadge(variant: HexagonBadgeVariant.empty, size: 52),
            ),
          ),
        ),
      ),
      error: (_, _) => const SizedBox(),
      data: (pinnedCodes) {
        final allAchievements = achievementsAsync.value ?? [];
        final unlockedMap = {
          for (final a in allAchievements)
            if (a.unlocked) a.code: a,
        };
        final filled = pinnedCodes
            .map((c) => unlockedMap[c])
            .whereType<AchievementModel>()
            .toList();
        final emptyCount = maxFeaturedBadges - filled.length;

        return _FeaturedSectionShell(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (filled.isNotEmpty)
                SizedBox(
                  height: 84,
                  child: ReorderableListView(
                    scrollDirection: Axis.horizontal,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    buildDefaultDragHandles: false,
                    onReorderItem: (oldIndex, newIndex) {
                      if (newIndex > oldIndex) newIndex--;
                      final updated = [...pinnedCodes];
                      final item = updated.removeAt(oldIndex);
                      updated.insert(newIndex, item);
                      ref.read(preferredBadgesProvider.notifier).reorder(updated);
                    },
                    children: [
                      for (int i = 0; i < filled.length; i++)
                        ReorderableDelayedDragStartListener(
                          key: ValueKey(filled[i].code),
                          index: i,
                          child: _SlotPadding(
                            child: _OwnBadgeSlot(
                              achievement: filled[i],
                              onTap: () => showBadgeDetail(
                                context,
                                filled[i],
                                onRemoveFromFeatured: () => ref
                                    .read(preferredBadgesProvider.notifier)
                                    .removeBadge(filled[i].code),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),

              for (int i = 0; i < emptyCount; i++)
                _SlotPadding(
                  child: _EmptySlot(
                    onTap: () => _pickBadge(
                      context,
                      ref,
                      pinnedCodes,
                      unlockedMap.values.toList(),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _pickBadge(
    BuildContext context,
    WidgetRef ref,
    List<String> current,
    List<AchievementModel> unlocked,
  ) async {
    if (current.length >= maxFeaturedBadges) return;
    final picked = await showBadgePicker(
      context,
      unlockedBadges: unlocked,
      alreadyPinned: current,
    );
    if (picked != null) {
      await ref.read(preferredBadgesProvider.notifier).addBadge(picked.code);
    }
  }
}

class _ViewerFeaturedBadges extends StatelessWidget {
  final List<String> pinnedCodes;
  final List<AchievementModel>? externalAchievements;

  const _ViewerFeaturedBadges({
    required this.pinnedCodes,
    this.externalAchievements,
  });

  @override
  Widget build(BuildContext context) {
    final map = {for (final a in externalAchievements ?? []) a.code: a};
    final filled = pinnedCodes
        .map((c) => map[c])
        .whereType<AchievementModel>()
        .take(maxFeaturedBadges)
        .toList();
    final lockedCount = maxFeaturedBadges - filled.length;

    return _FeaturedSectionShell(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (final a in filled)
            _SlotPadding(
              child: _OwnBadgeSlot(
                achievement: a,
                onTap: () => showBadgeDetail(context, a),
              ),
            ),
          for (int i = 0; i < lockedCount; i++)
            const _SlotPadding(
              child: _LockedSlot(),
            ),
        ],
      ),
    );
  }
}

class _FeaturedSectionShell extends StatelessWidget {
  final Widget child;
  const _FeaturedSectionShell({required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 10),
          child: Row(
            children: [
              Icon(
                Icons.workspace_premium_rounded,
                size: 15,
                color: context.colors.text2,
              ),
              const SizedBox(width: 6),
              Text(
                'Featured Badges',
                style: AppTypography.body1(context.colors.text2)
                    .copyWith(fontWeight: FontWeight.w600, letterSpacing: 0.3),
              ),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
          decoration: BoxDecoration(
            color: context.colors.surface2,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(scrollDirection: Axis.horizontal,child: child),
        ),
      ],
    );
  }
}

class _OwnBadgeSlot extends StatelessWidget {
  final AchievementModel achievement;
  final VoidCallback onTap;

  const _OwnBadgeSlot({
    required this.achievement,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          HexagonBadge(
            variant: HexagonBadgeVariant.unlocked,
            icon: achievement.icon,
            badgeColor: achievement.color,
            size: 52,
          ),
          const SizedBox(height: 6),
          SizedBox(
            width: 58,
            child: Text(
              achievement.title,
              style: AppTypography.body1(
                context.colors.text1,
              ).copyWith(fontSize: 10),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySlot extends StatelessWidget {
  final VoidCallback onTap;
  const _EmptySlot({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          HexagonBadge(variant: HexagonBadgeVariant.empty, size: 52),
          const SizedBox(height: 6),
          SizedBox(
            width: 58,
            child: Text(
              'Add',
              style: AppTypography.body1(
                context.colors.text2,
              ).copyWith(fontSize: 10),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class _LockedSlot extends StatelessWidget {
  const _LockedSlot();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        HexagonBadge(variant: HexagonBadgeVariant.locked, size: 52),
        const SizedBox(height: 6),
        SizedBox(
          width: 58,
          child: Text(
            '',
            style: AppTypography.body1(context.colors.text2).copyWith(fontSize: 10),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _SlotPadding extends StatelessWidget {
  final Widget child;
  const _SlotPadding({required this.child});

  @override
  Widget build(BuildContext context) =>
      Padding(padding: const EdgeInsets.symmetric(horizontal: 6), child: child);
}