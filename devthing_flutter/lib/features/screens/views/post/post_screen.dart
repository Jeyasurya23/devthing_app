import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/subscription_helper.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/post/widgets/devai_toggle_card.dart';
import 'package:devthing/features/screens/views/post/widgets/tag_input_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostScreen extends ConsumerStatefulWidget {
  const PostScreen({super.key});

  @override
  ConsumerState<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends ConsumerState<PostScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController stackController = TextEditingController();
  final List<String> stacks = [];
  bool isSwitched = false;
  bool isLoading = false;

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    stackController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    if (stacks.isEmpty) {
      context.showSnack('Add at least one technology tag');
      return;
    }

    setState(() => isLoading = true);

    await ref
        .read(postQuestionControllerProvider.notifier)
        .postQuestion(
          title: titleController.text.trim(),
          description: descriptionController.text.trim(),
          tags: List<String>.from(stacks),
          hasAiAnswer: isSwitched,
        );

    if (!mounted) return;

    setState(() => isLoading = false);

    final state = ref.read(postQuestionControllerProvider);

    state.whenOrNull(
      error: (_, _) {
        context.showSnack(
          "Unable to post your question. Please try again.",
          isError: true,
        );
      },
      data: (data) {
        context.showSnack(AppStrings.postSuccessMsg);
        titleController.clear();
        descriptionController.clear();
        stackController.clear();
        setState(() {
          stacks.clear();
          isSwitched = false;
        });
        ref.read(getAllQuestionsControllerProvider.notifier).getAllQuestions();
        ref.read(currentAuthProvider.notifier).fetchUser();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final devAiLimit = SubscriptionHelper.getDevAiLimit(user.subscriptionType);
    final canUseDevAi = user.devAiUsed < devAiLimit;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.newQuestion,
          style: AppTypography.heading3(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.questionTitle,
                  style: AppTypography.body1(context.colors.text2),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: titleController,
                  validator: Validators.required,
                  decoration: const InputDecoration(
                    hintText: AppStrings.questionTitleHint,
                  ),
                  maxLines: 2,
                  maxLength: 150,
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.fullQuestion,
                  style: AppTypography.body1(context.colors.text2),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: descriptionController,
                  validator: Validators.required,
                  decoration: const InputDecoration(
                    hintText: AppStrings.fullQuestionHint,
                  ),
                  maxLines: 6,
                  maxLength: 500,
                ),
                const SizedBox(height: 20),
                Text(
                  AppStrings.relatedTechnologies,
                  style: AppTypography.body1(context.colors.text2),
                ),
                const SizedBox(height: 6),
                TagInputField(
                  stackController: stackController,
                  stacks: stacks,
                  onTagAdded: (tag) => setState(() => stacks.add(tag)),
                  onTagRemoved: (index) =>
                      setState(() => stacks.removeAt(index)),
                ),
                const SizedBox(height: 20),
                DevAiToggleCard(
                  devAiLimit: devAiLimit,
                  devAiUsed: user.devAiUsed,
                  canUseDevAi: canUseDevAi,
                  isSwitched: isSwitched,
                  onToggle: canUseDevAi
                      ? (value) => setState(() => isSwitched = value)
                      : null,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: isLoading ? 'Posting' : AppStrings.postQuestion,
                    onPressed: isLoading ? null : _submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
