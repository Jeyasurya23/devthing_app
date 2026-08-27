import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/user_tap_target.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class QuestionsTab extends ConsumerStatefulWidget {
  const QuestionsTab({super.key, this.userId});
  final int? userId;

  @override
  ConsumerState<QuestionsTab> createState() => _QuestionsTabState();
}

class _QuestionsTabState extends ConsumerState<QuestionsTab> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (widget.userId == null) {
        ref.read(getMyQuestionsControllerProvider.notifier).getMyQuestions();
      } else {
        ref
            .read(getQuestionsByUserIdControllerProvider(widget.userId!).notifier)
            .fetch();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.userId == null
        ? ref.watch(getMyQuestionsControllerProvider)
        : ref.watch(getQuestionsByUserIdControllerProvider(widget.userId!));

    return state.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: context.colors.text2),
            const SizedBox(height: 12),
            Text(
              "Something went wrong",
              style: AppTypography.body2(context.colors.text2),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
      data: (myQuestions) {
        if (myQuestions == null || myQuestions.isEmpty) {
          // Wrapped in a scrollable so pull-to-refresh still works
          // even when there are no questions yet.
          return LayoutBuilder(
            builder: (context, constraints) {
              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight > 0
                          ? constraints.maxHeight
                          : 400,
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.forum_outlined,
                            size: 64,
                            color: context.colors.text2,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            AppStrings.noQuestionsYet,
                            style: AppTypography.heading3(context.colors.text1),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            AppStrings.noQuestionsYetSubTitle,
                            textAlign: TextAlign.center,
                            style: AppTypography.body2(context.colors.text2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        }

        final sortedQuestions = [...myQuestions]
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: sortedQuestions.length,
          itemBuilder: (context, index) {
            final card = sortedQuestions[index];
            final fullName = card.user.fullName;
            final tags = card.tags;

            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GestureDetector(
                onTap: () => context.pushNamed(
                  AppRouteConstants.threadRoute,
                  extra: card,
                ),
                child: Card(
                  elevation: 1.5,
                  color: context.colors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            UserTapTarget(
                              userId: card.user.id,
                              child: CircleAvatar(
                                radius: 25,
                                backgroundColor: fullName.avatarBgColor,
                                child: Text(
                                  card.user.username.initials,
                                  style: AppTypography.heading3(
                                    fullName.avatarTextColor,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  UserTapTarget(
                                    userId: card.user.id,
                                    child: Text(
                                      card.user.username,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    card.createdAt.timeAgo,
                                    style: AppTypography.body3(
                                      context.colors.text2,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (card.hasAiAnswer) _AiBadge(),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Text(
                          card.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (tags.isNotEmpty)
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: tags.asMap().entries.map((entry) {
                                final i = entry.key;
                                final tag = entry.value;
                                final color = AppColors
                                    .tagColors[i % AppColors.tagColors.length];
                                final bgColor =
                                    AppColors.tagBgColors[i %
                                        AppColors.tagBgColors.length];
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: Chip(
                                    backgroundColor: bgColor,
                                    side: BorderSide(color: bgColor),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    label: Text(
                                      tag,
                                      style: AppTypography.body2(color),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(
                              Icons.forum_outlined,
                              size: 22,
                              color: context.colors.text2,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              card.answers.toString(),
                              style: TextStyle(
                                color: context.colors.text2,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(width: 18),
                            Icon(
                              Icons.arrow_upward_outlined,
                              size: 22,
                              color: context.colors.text2,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              card.votes.toString(),
                              style: TextStyle(
                                color: context.colors.text2,
                                fontSize: 18,
                              ),
                            ),
                            const Spacer(),
                            Icon(
                              Icons.visibility_outlined,
                              size: 20,
                              color: context.colors.text2,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              card.views.toString(),
                              style: TextStyle(
                                color: context.colors.text2,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _AiBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      decoration: BoxDecoration(
        color: context.colors.accentDim,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: context.colors.accentDim),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, color: context.colors.accent, size: 18),
          const SizedBox(width: 4),
          Text(
            AppStrings.devAI,
            style: AppTypography.body1(context.colors.accent),
          ),
        ],
      ),
    );
  }
}