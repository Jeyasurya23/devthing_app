import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/models/answer_model.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/screens/views/threads/widgets/answer_card.dart';
import 'package:devthing/features/screens/views/threads/widgets/answer_form_sheet.dart';
import 'package:devthing/features/screens/views/threads/widgets/answer_header.dart';
import 'package:devthing/features/screens/views/threads/widgets/devai_answer_container.dart';
import 'package:devthing/features/screens/views/threads/widgets/question_form_sheet.dart';
import 'package:devthing/features/screens/views/threads/widgets/thread_answer_empty_state.dart';
import 'package:devthing/features/screens/views/threads/widgets/thread_header.dart';
import 'package:devthing/features/screens/views/threads/widgets/thread_input_box.dart';
import 'package:devthing/features/screens/views/threads/widgets/thread_stats.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ThreadScreen extends ConsumerStatefulWidget {
  final QuestionModel card;

  const ThreadScreen({super.key, required this.card});

  @override
  ConsumerState<ThreadScreen> createState() => _ThreadScreenState();
}

class _ThreadScreenState extends ConsumerState<ThreadScreen> {
  String selectedSort = AppStrings.top;
  final TextEditingController _commentController = TextEditingController();
  bool isPostingAnswer = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref
          .read(getQuestionControllerProvider.notifier)
          .getQuestion(widget.card.id),
    );
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  Future<void> _refresh() async {
    await ref
        .read(getQuestionControllerProvider.notifier)
        .getQuestion(widget.card.id);
  }

  void _showSnack(String message, {bool isError = false}) {
    if (!mounted) return;
    context.showSnack(message, isError: isError);
  }

  Future<void> _submitAnswer(int questionId) async {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;

    setState(() => isPostingAnswer = true);

    await ref
        .read(postAnswerControllerProvider.notifier)
        .postAnswer(questionId: questionId, answer: text);

    if (!mounted) return;
    setState(() => isPostingAnswer = false);

    final state = ref.read(postAnswerControllerProvider);
    state.whenOrNull(
      error: (e, _) => _showSnack("Something went wrong", isError: true),
      data: (_) {
        _commentController.clear();
        FocusScope.of(context).unfocus();
        _refresh();
      },
    );
  }

  Future<void> _editQuestion(QuestionModel card) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => QuestionFormSheet(
        initialTitle: card.title,
        initialDescription: card.description,
        initialTags: card.tags,
      ),
    );

    if (result != true) return;
  }

  Future<void> _deleteQuestion(int id) async {
    final confirmed = await _confirmDelete(
      title: 'Delete question?',
      message:
          'This will permanently remove your question and all its answers.',
    );
    if (confirmed != true) return;

    await ref
        .read(deleteQuestionControllerProvider.notifier)
        .deleteQuestion(id);

    if (!mounted) return;
    final state = ref.read(deleteQuestionControllerProvider);
    state.whenOrNull(
      error: (e, _) => _showSnack("Something went wrong", isError: true),
      data: (_) {
        ref.read(getAllQuestionsControllerProvider.notifier).getAllQuestions();
        Navigator.pop(context);
      },
    );
  }

  Future<void> _editAnswer(AnswerModel answer) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AnswerFormSheet(initialAnswer: answer.answer),
    );

    if (result != true) return;
  }

  Future<void> _deleteAnswer(int answerId) async {
    final confirmed = await _confirmDelete(
      title: 'Delete answer?',
      message: 'This action cannot be undone.',
    );
    if (confirmed != true) return;

    await ref
        .read(deleteAnswerControllerProvider.notifier)
        .deleteAnswer(answerId);

    if (!mounted) return;
    final state = ref.read(deleteAnswerControllerProvider);
    state.whenOrNull(
      error: (e, _) {
        _showSnack("Something went wrong", isError: true);
      },
      data: (_) {
        ref.read(getAllQuestionsControllerProvider.notifier).getAllQuestions();
        Navigator.pop(context);
      },
    );
  }

  Future<bool?> _confirmDelete({
    required String title,
    required String message,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text('Delete', style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
  }

  Future<void> _toggleUpvote(int answerId) async {
    await ref
        .read(toggleAnswerUpvoteControllerProvider.notifier)
        .toggleUpvote(answerId);

    if (!mounted) return;
    final state = ref.read(toggleAnswerUpvoteControllerProvider);
    state.whenOrNull(
      error: (e, _) => _showSnack("Something went wrong", isError: true),
      data: (_) => _refresh(),
    );
  }

  Future<void> _toggleQuestionUpvote(int questionId) async {
    await ref
        .read(toggleQuestionUpvoteControllerProvider.notifier)
        .toggleUpvote(questionId);

    if (!mounted) return;
    final state = ref.read(toggleQuestionUpvoteControllerProvider);
    state.whenOrNull(
      error: (e, _) => _showSnack("Something went wrong", isError: true),
      data: (_) => _refresh(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(getQuestionControllerProvider);
    final currentUser = ref.watch(currentUserProvider);

    ref.listen(editQuestionControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (data) {
          if (data != null) {
            _refresh();
            _showSnack('Question updated');
          }
        },
        error: (e, _) => _showSnack("Something went wrong", isError: true),
      );
    });

    ref.listen(editAnswerControllerProvider, (prev, next) {
      next.whenOrNull(
        data: (data) {
          if (data != null) {
            _refresh();
            _showSnack('Answer updated');
          }
        },
        error: (e, _) => _showSnack("Something went wrong", isError: true),
      );
    });

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Text(
          AppStrings.threads,
          style: AppTypography.heading2(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: state.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text("Something went wrong", textAlign: TextAlign.center),
            ),
          ),
          data: (card) {
            if (card == null) return const SizedBox();

            final isOwner =
                currentUser != null && card.user.id == currentUser.id;
            final tags = List<String>.from(card.tags);

            // Partition: pin current user's answer to top, then sort rest
            final mine = <AnswerModel>[];
            final others = <AnswerModel>[];

            for (final a in card.answerList) {
              if (currentUser != null && a.user.id == currentUser.id) {
                mine.add(a);
              } else {
                others.add(a);
              }
            }

            if (selectedSort == AppStrings.top) {
              others.sort((a, b) => b.upvotes.compareTo(a.upvotes));
              mine.sort((a, b) => b.upvotes.compareTo(a.upvotes));
            } else {
              others.sort((a, b) => b.createdAt.compareTo(a.createdAt));
              mine.sort((a, b) => b.createdAt.compareTo(a.createdAt));
            }

            final sortedAnswers = [...mine, ...others];

            return Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _refresh,
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ThreadHeader(
                              card: card,
                              isOwner: isOwner,
                              onEdit: () => _editQuestion(card),
                              onDelete: () => _deleteQuestion(card.id),
                            ),

                            const SizedBox(height: 16),

                            Text(
                              card.title,
                              style: AppTypography.heading2(
                                context.colors.text1,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              card.description,
                              style: AppTypography.body1(context.colors.text1),
                            ),

                            if (tags.isNotEmpty) ...[
                              const SizedBox(height: 14),
                              _TagsRow(tags: tags),
                            ],

                            const SizedBox(height: 18),

                            ThreadStats(
                              answers: card.answers,
                              views: card.views,
                              votes: card.votes,
                              isUpvoted: card.isUpvoted,
                              hasAiAnswer: card.hasAiAnswer,
                              onUpvote: () => _toggleQuestionUpvote(card.id),
                            ),

                            const SizedBox(height: 18),

                            AnswersHeader(
                              count: card.answers,
                              selectedSort: selectedSort,
                              onSortChanged: (value) =>
                                  setState(() => selectedSort = value),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),

                        if (card.hasAiAnswer) ...[
                          DeviAIAnswer(card: card),
                          const SizedBox(height: 20),
                        ],

                        if (sortedAnswers.isEmpty)
                          const ThreadAnswerEmptyState()
                        else
                          ...sortedAnswers.map((answer) {
                            final isAnswerOwner =
                                currentUser != null &&
                                answer.user.id == currentUser.id;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: AnswerCard(
                                answer: answer,
                                isOwner: isAnswerOwner,
                                onEdit: () => _editAnswer(answer),
                                onDelete: () => _deleteAnswer(answer.id),
                                onUpvote: () => _toggleUpvote(answer.id),
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                ),

                ThreadInputBox(
                  commentController: _commentController,
                  isPosting: isPostingAnswer,
                  onSend: () => _submitAnswer(card.id),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TagsRow extends StatelessWidget {
  const _TagsRow({required this.tags});
  final List<String> tags;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: tags.asMap().entries.map((entry) {
        final index = entry.key;
        final tag = entry.value;

        final color = AppColors.tagColors[index % AppColors.tagColors.length];
        final bgColor =
            AppColors.tagBgColors[index % AppColors.tagBgColors.length];

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(tag, style: AppTypography.body3(color)),
        );
      }).toList(),
    );
  }
}
