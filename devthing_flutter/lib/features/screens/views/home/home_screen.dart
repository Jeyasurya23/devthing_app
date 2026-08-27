import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/home/widgets/empty_questions.dart';
import 'package:devthing/features/screens/views/home/widgets/filter_tags_bar.dart';
import 'package:devthing/features/screens/views/home/widgets/question_card.dart';
import 'package:devthing/features/screens/views/home/widgets/title_bar.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/screens/views/notifications/controller/notification_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  String selectedTag = AppStrings.all;

  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        ref.read(getAllQuestionsControllerProvider.notifier).getAllQuestions());
        ref.read(notificationControllerProvider.notifier).getNotifications(silent: true);
  }

  List<String> _getFilterTags(List<QuestionModel> questions) {
    final tags = questions.expand((q) => q.tags).toSet().toList();
    return [AppStrings.all, ...tags];
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final state = ref.watch(getAllQuestionsControllerProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            TitleBar(),
            const SizedBox(height: 14),
            state.when(
              loading: () => const SizedBox(),
              error: (_, _) => const SizedBox(),
              data: (questions) {
                if (questions == null || questions.isEmpty) {
                  return const SizedBox();
                }
                final filterTags = _getFilterTags(questions);
                return FilterTagsBar(
                  filterTags: filterTags,
                  selectedTag: selectedTag,
                  onTagSelected: (tag) => setState(() => selectedTag = tag),
                );
              },
            ),
            const SizedBox(height: 14),
            Expanded(
              child: state.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => EmptyQuestions(
                  isLoading: false,
                  onRefresh: () => ref
                      .read(getAllQuestionsControllerProvider.notifier)
                      .getAllQuestions(),
                ),
                data: (questions) {
                  if (questions == null || questions.isEmpty) {
                    return EmptyQuestions(
                      isLoading: false,
                      onRefresh: () => ref
                          .read(getAllQuestionsControllerProvider.notifier)
                          .getAllQuestions(),
                    );
                  }

                  final filteredQuestions = selectedTag == AppStrings.all
                      ? questions
                      : questions
                          .where((q) => q.tags.contains(selectedTag))
                          .toList();

                  final sortedQuestions = [...filteredQuestions]
                        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

                  return RefreshIndicator(
                    onRefresh: () async => ref
                        .read(getAllQuestionsControllerProvider.notifier)
                        .getAllQuestions(),
                    child: ListView.builder(
                      itemCount: sortedQuestions.length,
                      itemBuilder: (context, index) {
                        final card = sortedQuestions[index];

                        return QuestionCard(
                          fullName: card.user.fullName,
                          username: card.user.username,
                          createdAt: card.createdAt.toString(),
                          hasAiAnswer: card.hasAiAnswer,
                          title: card.title,
                          tags: List<String>.from(card.tags),
                          answers: card.answers,
                          votes: card.votes,
                          onTap: () => context.pushNamed(
                            AppRouteConstants.threadRoute,
                            extra: card,
                          ), 
                          views: card.views,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}