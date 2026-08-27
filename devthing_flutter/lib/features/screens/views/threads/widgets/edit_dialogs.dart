import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/models/answer_model.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void showEditQuestionDialog(
    BuildContext context, WidgetRef ref, QuestionModel card) {
  final titleController = TextEditingController(text: card.title);
  final descController = TextEditingController(text: card.description);

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Edit question'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: 'Title'),
            maxLines: 2,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: descController,
            decoration: const InputDecoration(labelText: 'Description'),
            maxLines: 5,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            Navigator.pop(ctx);
            await ref.read(editQuestionControllerProvider.notifier).editQuestion(
                  id: card.id,
                  title: titleController.text.trim(),
                  description: descController.text.trim(),
                );
            ref.read(getQuestionControllerProvider.notifier).getQuestion(card.id);
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}

void showEditAnswerDialog(
    BuildContext context, WidgetRef ref, AnswerModel answer) {
  final answerController = TextEditingController(text: answer.answer);

  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Edit answer'),
      content: TextField(
        controller: answerController,
        decoration: const InputDecoration(labelText: 'Answer'),
        maxLines: 5,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () async {
            Navigator.pop(ctx);
            await ref.read(editAnswerControllerProvider.notifier).editAnswer(
                  answerId: answer.id,
                  answer: answerController.text.trim(),
                );
          },
          child: const Text('Save'),
        ),
      ],
    ),
  );
}