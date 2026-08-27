import 'dart:math' as math;

import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/models/xp_model.dart';
import 'package:devthing/features/screens/views/progress/controller/level_tiers_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardDeveloperLevel extends ConsumerStatefulWidget {
  const DashboardDeveloperLevel({
    super.key,
    required this.xp,
    required this.rank,
    required this.badges,
  });

  final XpModel xp;
  final String rank;
  final int badges;

  @override
  ConsumerState<DashboardDeveloperLevel> createState() =>
      _DashboardDeveloperLevelState();
}

class _DashboardDeveloperLevelState extends ConsumerState<DashboardDeveloperLevel>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  bool _showBack = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flip() {
    if (_showBack) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() => _showBack = !_showBack);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Evolutions', style: AppTypography.heading2(context.colors.text1)),
          const SizedBox(height: 4),
          Text(
            _showBack
                ? 'Tap the card to flip back.'
                : 'Every answer, question, and contribution helps you level up.',
            style: AppTypography.body2(context.colors.text2),
          ),
          const SizedBox(height: 18),
          GestureDetector(
            onTap: _flip,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final angle = _controller.value * math.pi;
                final isBack = angle > math.pi / 2;
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0015)
                    ..rotateY(angle),
                  child: isBack
                      ? Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()..rotateY(math.pi),
                          child: _EvolutionCardBack(xp: widget.xp),
                        )
                      : _EvolutionCardFront(
                          xp: widget.xp,
                          rank: widget.rank,
                          badges: widget.badges,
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

class _EvolutionCardFront extends StatelessWidget {
  const _EvolutionCardFront({
    required this.xp,
    required this.rank,
    required this.badges,
  });

  final XpModel xp;
  final String rank;
  final int badges;

  @override
  Widget build(BuildContext context) {
    final title = xp.tierTitle;
    final icon = xp.tierIcon;
    final color = xp.tierColor;
    final isMax = xp.maxLevel;

    final span = xp.requiredXpForNextLevel - xp.currentLevelFloorXp;
    final remaining = isMax ? 0 : (xp.requiredXpForNextLevel - xp.xp).clamp(0, span);

    return Container(
      key: const ValueKey('front'),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.colors.surface,
            color.withValues(alpha: .05),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.colors.border, width: .5),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: .12),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .12),
                  shape: BoxShape.circle,
                  border: Border.all(color: color, width: 2),
                ),
                child: Icon(icon, size: 34, color: color),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppTypography.heading3(context.colors.text1)),
                    const SizedBox(height: 4),
                    Text('Level ${xp.level}', style: AppTypography.body2(context.colors.text2)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: color, width: 2),
                ),
                child: Text(
                  '${xp.xp} XP',
                  style: AppTypography.body2(color).copyWith(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Align(
            alignment: Alignment.centerLeft,
            child: Text('Progress', style: AppTypography.body2(context.colors.text2)),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: LinearProgressIndicator(
              value: xp.progress,
              minHeight: 10,
              backgroundColor: context.colors.border,
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('${xp.xp} XP', style: AppTypography.body3(context.colors.text1)),
              Text('${xp.requiredXpForNextLevel} XP', style: AppTypography.body3(context.colors.text1)),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color, width: 2),
            ),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(color: color.withValues(alpha: .15), shape: BoxShape.circle),
                  child: Icon(Icons.trending_up_rounded, color: color, size: 22),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Next Milestone', style: AppTypography.body3(context.colors.text2)),
                      const SizedBox(height: 4),
                      Text(
                        isMax
                            ? 'You\'ve reached Max Level!'
                            : '$remaining XP to reach ${xp.nextTierTitle ?? "the next tier"}',
                        style: AppTypography.body1(context.colors.text1).copyWith(fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Divider(color: context.colors.border, height: 1),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _LevelStat(
                  icon: Icons.workspace_premium_rounded,
                  label: 'Rank',
                  value: rank.isEmpty ? '-' : '#$rank',
                  color: color,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _LevelStat(
                  icon: Icons.emoji_events_outlined,
                  label: 'Badges',
                  value: '$badges',
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.touch_app_outlined, size: 13, color: context.colors.text1),
              const SizedBox(width: 4),
              Text(
                'Tap card for level roadmap',
                style: AppTypography.body3(context.colors.text1).copyWith(fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EvolutionCardBack extends ConsumerWidget {
  const _EvolutionCardBack({required this.xp});

  final XpModel xp;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tiersAsync = ref.watch(levelTiersControllerProvider);
    final currentColor = xp.tierColor;
    final level = xp.level;
    final isMax = xp.maxLevel;

    return Container(
      key: const ValueKey('back'),
      constraints: const BoxConstraints(minHeight: 460),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            context.colors.surface,
            currentColor.withValues(alpha: .05),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: currentColor.withValues(alpha: .35), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: currentColor.withValues(alpha: .0),
            blurRadius: 32,
            spreadRadius: 2,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: currentColor,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: currentColor.withValues(alpha: .6),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'DEVELOPER ROADMAP',
                style: AppTypography.body3(currentColor).copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.8,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'You\'re ${xp.tierTitle} · Level $level',
            style: AppTypography.heading3(context.colors.text1),
          ),
          const SizedBox(height: 18),
          tiersAsync.when(
            data: (tiers) => Column(
              children: tiers.map((tier) {
                final isCurrent = tier.key == xp.tierKey;
                final isPast = level > tier.maxLevel;
                final tierColor = tier.color;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: context.colors.surface.withValues(alpha: .5),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isCurrent ? tierColor : context.colors.border,
                      width: isCurrent ? 3 : .5,
                    ),
                    boxShadow: isCurrent
                        ? [
                            BoxShadow(
                              color: tierColor.withValues(alpha: .25),
                              blurRadius: 14,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: (isPast || isCurrent ? tierColor : context.colors.border)
                              .withValues(alpha: .15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          tier.icon,
                          size: 18,
                          color: isPast || isCurrent ? tierColor : context.colors.text1,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tier.title,
                              style: AppTypography.body1(context.colors.text1).copyWith(
                                fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                            Text('Lv ${tier.minLevel}–${tier.maxLevel}',
                                style: AppTypography.body3(context.colors.text2)),
                          ],
                        ),
                      ),
                      if (isCurrent)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: tierColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.my_location_rounded, size: 11, color: Colors.white),
                              const SizedBox(width: 3),
                              Text(
                                'YOU',
                                style: AppTypography.body3(Colors.white)
                                    .copyWith(fontSize: 10, fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        )
                      else if (isPast)
                        Icon(Icons.check_circle_rounded, size: 16, color: tierColor.withValues(alpha: .7))
                      else
                        Icon(Icons.lock_outline_rounded, size: 15, color: context.colors.text3),
                    ],
                  ),
                );
              }).toList(),
            ),
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (_, _) => const SizedBox(),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: currentColor.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: currentColor, width: 2),
            ),
            child: Row(
              children: [
                Icon(Icons.bolt_rounded, size: 18, color: currentColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isMax
                        ? 'Max level reached — legendary status.'
                        : '${(xp.requiredXpForNextLevel - xp.xp).clamp(0, xp.requiredXpForNextLevel)} XP until your next evolution',
                    style: AppTypography.body3(context.colors.text1),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.flip_camera_android_outlined, size: 13, color: context.colors.text1),
                const SizedBox(width: 4),
                Text(
                  'Tap to flip back',
                  style: AppTypography.body3(context.colors.text1).copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelStat extends StatelessWidget {
  const _LevelStat({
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
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color, width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 8),
          Text(value, style: AppTypography.heading3(context.colors.text1)),
          const SizedBox(height: 4),
          Text(label, style: AppTypography.body3(context.colors.text2)),
        ],
      ),
    );
  }
}