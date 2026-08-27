import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/provider/home_tab_provider.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/subscription_helper.dart';
import 'package:devthing/features/screens/views/dashboard/controller/heatmap_controller.dart';
import 'package:devthing/features/screens/views/dashboard/controller/tech_stack_controller.dart';
import 'package:devthing/features/screens/views/dashboard/controller/weekly_activity_controller.dart';
import 'package:devthing/features/screens/views/dashboard/controller/xp_controller.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_app_bar.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_dev_ai_card.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_header.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_heatmap.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_stats.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_tech_stack.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/dashboard_weekly_activity.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/progess_preview_card.dart';
import 'package:devthing/features/screens/views/progress/controller/achievements_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    
    final user = ref.watch(currentUserProvider);
    final xpAsync = ref.watch(xpControllerProvider);
    final achievementsAsync = ref.watch(achievementsControllerProvider);

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final xp = xpAsync.asData?.value;
    final achievements = achievementsAsync.asData?.value ?? [];
    final unlockedCount = achievements.where((a) => a.unlocked).length;
    final totalCount = achievements.length;

    return Scaffold(
      appBar: DashboardAppBar(),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await ref.read(currentAuthProvider.notifier).fetchUser();
            await ref.read(xpControllerProvider.notifier).refresh();
            await ref.read(achievementsControllerProvider.notifier).refresh();
            await ref.read(techStackControllerProvider.notifier).refresh();
            await ref.read(weeklyActivityControllerProvider.notifier).refresh();
            await ref.read(heatmapControllerProvider.notifier).refresh();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardHeader(name: user.fullName),
                Align(alignment: Alignment.centerRight, child: const _RefreshHint()),
                DashboardStats(
                  questions: user.questions,
                  answers: user.answers,
                  upvotes: user.upvotes,
                  devAiUsed: user.devAiUsed,
                  devAiTotal: SubscriptionHelper.getDevAiLimit(
                    user.subscriptionType,
                  ),
                ),
                DashboardHeatmap(),
                DashboardDevAiCard(
                  used: user.devAiUsed,
                  total: SubscriptionHelper.getDevAiLimit(user.subscriptionType),
                  subscription: user.subscriptionType.toUpperCase(),
                  showUpgradeButton: user.subscriptionType == 'FREE'
                      ? true
                      : false,
                ),
                DashboardWeeklyActivity(),
                DashboardTechStack(),
                if (xp != null)
                ProgressPreviewCard(
                  xp: xp,
                  unlockedCount: unlockedCount,
                  totalCount: totalCount,
                  onTap: () => ref.read(homeTabProvider.notifier).setTab(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RefreshHint extends StatelessWidget {
  const _RefreshHint();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 20, 4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.refresh_rounded, size: 13, color: context.colors.text2),
          const SizedBox(width: 4),
          Text(
            'Pull to refresh for the latest',
            style: AppTypography.body3(context.colors.text2),
          ),
        ],
      ),
    );
  }
}