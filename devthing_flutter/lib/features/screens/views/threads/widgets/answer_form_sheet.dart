import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnswerFormSheet extends ConsumerStatefulWidget {
  const AnswerFormSheet({super.key, required this.initialAnswer});

  final String initialAnswer;

  @override
  ConsumerState<AnswerFormSheet> createState() => _AnswerFormSheetState();
}

class _AnswerFormSheetState extends ConsumerState<AnswerFormSheet> {
  late final TextEditingController answerController;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    answerController = TextEditingController(text: widget.initialAnswer);
  }

  @override
  void dispose() {
    answerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.bg,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.colors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Edit answer',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: answerController,
              maxLines: 5,
              decoration: const InputDecoration(labelText: 'Answer'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        if (answerController.text.trim().isEmpty) {
                          context.showSnack('Answer cannot be empty');
                          return;
                        }

                        setState(() => isSaving = true);

                        final answers = ref
                            .read(getQuestionControllerProvider)
                            .value
                            ?.answerList;

                        final answerId = answers
                            ?.firstWhere(
                                (a) => a.answer == widget.initialAnswer)
                            .id;

                        if (answerId == null) return;

                        await ref
                            .read(editAnswerControllerProvider.notifier)
                            .editAnswer(
                              answerId: answerId,
                              answer: answerController.text.trim(),
                            );

                        if (!context.mounted) return;
                        Navigator.of(context).pop();
                      },
                child: isSaving
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Save changes'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}