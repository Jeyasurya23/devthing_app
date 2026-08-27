import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/hexagon_badge.dart';
import 'package:devthing/features/screens/views/progress/models/achievement_model.dart';
import 'package:flutter/material.dart';

Future<AchievementModel?> showBadgePicker(
  BuildContext context, {
  required List<AchievementModel> unlockedBadges,
  required List<String> alreadyPinned,
}) {
  return showModalBottomSheet<AchievementModel>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _BadgePickerSheet(
      unlockedBadges: unlockedBadges,
      alreadyPinned: alreadyPinned,
    ),
  );
}

class _BadgePickerSheet extends StatefulWidget {
  final List<AchievementModel> unlockedBadges;
  final List<String> alreadyPinned;

  const _BadgePickerSheet({
    required this.unlockedBadges,
    required this.alreadyPinned,
  });

  @override
  State<_BadgePickerSheet> createState() => _BadgePickerSheetState();
}

class _BadgePickerSheetState extends State<_BadgePickerSheet> {
  String _search = '';

  List<AchievementModel> get _filtered {
    final q = _search.toLowerCase();
    return widget.unlockedBadges
        .where((a) =>
            !widget.alreadyPinned.contains(a.code) &&
            (q.isEmpty ||
                a.title.toLowerCase().contains(q) ||
                a.category.toLowerCase().contains(q)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final maxH = MediaQuery.of(context).size.height * 0.72;

    return Container(
      constraints: BoxConstraints(maxHeight: maxH),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: context.colors.surface2,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Text(
                  'Pick a Featured Badge',
                  style: AppTypography.heading3(context.colors.text1)
                      .copyWith(fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Icon(
                    Icons.close_rounded,
                    color: context.colors.text2,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Select from your unlocked badges',
              style: AppTypography.body1(context.colors.text2),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              style: AppTypography.body2(context.colors.text1),
              decoration: InputDecoration(
                hintText: 'Search badges…',
                hintStyle: AppTypography.body2(context.colors.text2),
                prefixIcon: Icon(Icons.search_rounded, color: context.colors.text2, size: 20),
                filled: true,
                fillColor: context.colors.surface2,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: _filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.emoji_events_outlined,
                          size: 48,
                          color: context.colors.text2,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          widget.unlockedBadges.isEmpty
                              ? 'No badges unlocked yet'
                              : 'All unlocked badges are already pinned',
                          style: AppTypography.body2(context.colors.text2),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  )
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 8,
                      childAspectRatio: 0.75,
                    ),
                    itemCount: _filtered.length,
                    itemBuilder: (ctx, i) {
                      final a = _filtered[i];
                      return GestureDetector(
                        onTap: () => Navigator.of(context).pop(a),
                        child: Column(
                          children: [
                            HexagonBadge(
                              variant: HexagonBadgeVariant.unlocked,
                              icon: a.icon,
                              badgeColor: a.color,
                              size: 54,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              a.title,
                              style: AppTypography.body1(context.colors.text2)
                                  .copyWith(fontWeight: FontWeight.w500),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
