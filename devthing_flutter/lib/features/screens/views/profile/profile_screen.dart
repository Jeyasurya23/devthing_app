import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/provider/viewed_user.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/answer_tab.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/featured_badges_row.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/main_tab.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/profile_badges.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/profile_circle.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/question_tab.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/tech_stack.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/user_details.dart';
import 'package:devthing/features/widgets/notification_bell_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key, this.userId, this.showBackButton = false});

  final int? userId;
  final bool showBackButton;

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => widget.userId == null;

  bool _isRefreshing = false;

  bool _isOwnProfile(WidgetRef refLike) {
    final myId = ref.read(currentUserProvider)?.id;
    return widget.userId == null || widget.userId == myId;
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(_refreshAll);
  }

  Future<void> _refreshAll() async {
    if (_isRefreshing) return;
    setState(() => _isRefreshing = true);

    try {
      if (_isOwnProfile(ref)) {
        await Future.wait<void>([
          ref.read(currentAuthProvider.notifier).fetchUser(),
          ref
              .read(getMyQuestionsControllerProvider.notifier)
              .getMyQuestions(),
          ref
              .read(getAnsweredQuestionsControllerProvider.notifier)
              .getAnsweredQuestions(),
        ]);
      } else {
        final id = widget.userId!;
        await Future.wait<void>([
          ref.refresh(viewedUserProvider(id).future),
          ref
              .read(getQuestionsByUserIdControllerProvider(id).notifier)
              .fetch(),
          ref
              .read(getAnsweredQuestionsByUserIdControllerProvider(id).notifier)
              .fetch(),
        ]);
      }
    } catch (e, st) {
      debugPrint('Profile refresh failed: $e\n$st');
    } finally {
      if (mounted) setState(() => _isRefreshing = false);
    }
  }

  void _editScreen() => context.pushNamed(AppRouteConstants.editProfile);
  void _settingsScreen() => context.pushNamed(AppRouteConstants.settingsRoute);

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final isOwnProfile = _isOwnProfile(ref);

    final User? maybeUser;
    if (isOwnProfile) {
      maybeUser = ref.watch(currentUserProvider);
    } else {
      final asyncUser = ref.watch(viewedUserProvider(widget.userId!));
      maybeUser = asyncUser.value;
    }

    if (maybeUser == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final User user = maybeUser;

    return Scaffold(
      appBar: AppBar(
        leading: widget.showBackButton
            ? IconButton(
                onPressed: () => context.pop(),
                icon: Icon(Icons.arrow_back, color: context.colors.text2),
              )
            : IconButton(
                onPressed: () =>
                    context.pushNamed(AppRouteConstants.postRoute),
                icon: Icon(Icons.add, color: context.colors.text2, size: 24),
              ),
        title: Text(
          '@${user.username}',
          style: AppTypography.heading3(context.colors.text1),
        ),
        centerTitle: false,
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.symmetric(horizontal: 6),
                onPressed: _isRefreshing ? null : _refreshAll,
                icon: _isRefreshing
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: context.colors.text2,
                        ),
                      )
                    : Icon(
                        Icons.refresh,
                        color: context.colors.text2,
                        size: 22,
                      ),
              ),
              if (isOwnProfile) ...[
                const NotificationBellButton(),
                IconButton(
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  onPressed: _settingsScreen,
                  icon: Icon(
                    Icons.settings,
                    color: context.colors.text2,
                    size: 20,
                  ),
                ),
              ],
              const SizedBox(width: 8),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: DefaultTabController(
          key: ValueKey(Theme.of(context).brightness),
          length: 3,
          child: NestedScrollView(
            key: const PageStorageKey('profile_nested_scroll'),
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              ProfileCircle(currentUser: user, radius: 60),
                              const SizedBox(width: 12),
                              UserDetails(currentUser: user),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Container(
                              height: 24,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                              decoration: BoxDecoration(
                                color: context.colors.accent.withValues(
                                  alpha: 0.12,
                                ),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: context.colors.accent.withValues(
                                    alpha: 0.3,
                                  ),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.auto_awesome_rounded,
                                    size: 12,
                                    color: context.colors.accent,
                                  ),
                                  const SizedBox(width: 5),
                                  Text(
                                    user.tierTitle,
                                    style: TextStyle(
                                      color: context.colors.accent,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                      letterSpacing: 0.2,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Container(
                                    width: 1,
                                    height: 12,
                                    color: context.colors.accent,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    'Level ${user.level}',
                                    style: TextStyle(
                                      color: context.colors.accent,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: context.colors.surface2,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Text(
                              user.description,
                              style: AppTypography.body1(context.colors.text2),
                            ),
                          ),
                          const SizedBox(height: 8),
                          TechStack(currentUser: user),
                          const SizedBox(height: 16),

                          FeaturedBadgesRow(
                            isOwnProfile: isOwnProfile,
                            externalPinnedCodes: isOwnProfile
                                ? null
                                : user.pinnedBadges,
                            externalAchievements: isOwnProfile
                                ? null
                                : user.achievements,
                          ),

                          const SizedBox(height: 12),
                          if (isOwnProfile) ...[
                            SizedBox(
                              width: double.infinity,
                              child: AppButton(
                                text: AppStrings.editProfile,
                                onPressed: _editScreen,
                              ),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ],
                      ),
                    ),
                  ),
                  MainTab(),
                ];
              },
              body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TabBarView(
                  children: [
                    QuestionsTab(userId: isOwnProfile ? null : widget.userId),
                    AnswersTab(userId: isOwnProfile ? null : widget.userId),
                    ProfileBadges(user: user, isOwnProfile: isOwnProfile),
                  ],
                ),
              ),
            ),
          ),
        ),
    );
  }
}