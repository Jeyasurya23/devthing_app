import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/controller/xp_controller.dart';
import 'package:devthing/features/screens/views/progress/controller/achievements_controller.dart';
import 'package:devthing/features/screens/views/progress/widgets/achievement_card.dart';
import 'package:devthing/features/screens/views/progress/widgets/dashboard_developer_level.dart';
import 'package:devthing/features/widgets/notification_bell_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final xpAsync = ref.watch(xpControllerProvider);
    final achievementsAsync = ref.watch(achievementsControllerProvider);
    final badgeCount = achievementsAsync.asData?.value
            .where((a) => a.unlocked).length ?? 0;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleSpacing: 20,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: context.colors.accentDim,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: context.colors.accent.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.emoji_events_rounded,
                  color: context.colors.accent,
                  size: 16,
                ),
              ),
              const SizedBox(width: 10),
              Text('Progress', style: AppTypography.heading2(context.colors.text1)),
            ],
          ),
          actions: const [NotificationBellButton()],
          bottom: TabBar(
            indicatorColor: context.colors.accent,
            dividerColor: context.colors.text3,
            indicatorWeight: 4,
            labelColor: context.colors.accent,
            unselectedLabelColor: context.colors.text2,
            tabs: const [
              Tab(text: 'Dev Evolution'),
              Tab(text: 'Milestones'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            RefreshIndicator(
              onRefresh: () => ref.read(xpControllerProvider.notifier).refresh(),
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    xpAsync.when(
                      data: (xp) => xp == null
                          ? const _ProgressErrorState()
                          : DashboardDeveloperLevel(
                              xp: xp,
                              rank: '-',
                              badges: badgeCount,
                            ),
                      loading: () => const Padding(
                        padding: EdgeInsets.symmetric(vertical: 60),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                      error: (_, _) => const _ProgressErrorState(),
                    ),
                  ],
                ),
              ),
            ),
            RefreshIndicator(
              onRefresh: () => ref.read(achievementsControllerProvider.notifier).refresh(),
              child: achievementsAsync.when(
                data: (achievements) {
                  final unlocked = achievements.where((a) => a.unlocked).toList();
                  final locked = achievements.where((a) => !a.unlocked).toList();
                  final sorted = [...unlocked, ...locked];

                  return SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(22, 20, 22, 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Milestones',
                                      style: AppTypography.heading2(context.colors.text1)),
                                  const SizedBox(height: 4),
                                  Text('Unlock badges as you contribute.',
                                      style: AppTypography.body2(context.colors.text2)),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, _) => SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: const _ProgressErrorState(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProgressErrorState extends StatelessWidget {
  const _ProgressErrorState();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          Icon(Icons.wifi_off_rounded, size: 40, color: context.colors.text3),
          const SizedBox(height: 12),
          Text('Couldn\'t load your progress', style: AppTypography.body2(context.colors.text2)),
        ],
      ),
    );
  }
}