import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class QuestionFormSheet extends ConsumerStatefulWidget {
  const QuestionFormSheet({
    super.key,
    required this.initialTitle,
    required this.initialDescription,
    required this.initialTags,
  });

  final String initialTitle;
  final String initialDescription;
  final List<String> initialTags;

  @override
  ConsumerState<QuestionFormSheet> createState() => _QuestionFormSheetState();
}

class _QuestionFormSheetState extends ConsumerState<QuestionFormSheet> {
  late final TextEditingController titleController;
  late final TextEditingController descController;
  final TextEditingController tagInputController = TextEditingController();
  late List<String> tags;
  bool isSaving = false;

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.initialTitle);
    descController = TextEditingController(text: widget.initialDescription);
    tags = List<String>.from(widget.initialTags);
  }

  @override
  void dispose() {
    titleController.dispose();
    descController.dispose();
    tagInputController.dispose();
    super.dispose();
  }

  void _addTag(String raw) {
    final tag = raw.trim().toUpperCase();
    if (tag.isEmpty) return;
    if (tags.length >= 5) {
      context.showSnack('You can add up to 5 tags');
      return;
    }
    if (tags.any((t) => t.toLowerCase() == tag.toLowerCase())) {
      tagInputController.clear();
      return;
    }
    setState(() {
      tags.add(tag);
      tagInputController.clear();
    });
  }

  void _removeTag(String tag) {
    setState(() => tags.remove(tag));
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
              'Edit question',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: titleController,
              maxLines: 2,
              decoration: const InputDecoration(labelText: 'Title'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: descController,
              maxLines: 5,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
            const SizedBox(height: 14),
            Text(
              'Tags',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: context.colors.text2,
                  ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: tagInputController,
              decoration: InputDecoration(
                labelText: 'Add a tag',
                hintText: 'e.g. spring-boot',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.add_rounded),
                  onPressed: () => _addTag(tagInputController.text),
                ),
              ),
              textInputAction: TextInputAction.done,
              onSubmitted: _addTag,
            ),
            if (tags.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: tags.map((tag) {
                  return Chip(
                    label: Text(tag),
                    labelStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.colors.accent,
                        ),
                    backgroundColor: context.colors.accent.withValues(alpha: 0.12),
                    deleteIcon: Icon(
                      Icons.close_rounded,
                      size: 16,
                      color: context.colors.accent,
                    ),
                    onDeleted: () => _removeTag(tag),
                    side: BorderSide(color: context.colors.accent.withValues(alpha: 0.25)),
                  );
                }).toList(),
              ),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: isSaving
                    ? null
                    : () async {
                        if (titleController.text.trim().isEmpty ||
                            descController.text.trim().isEmpty) {
                          context.showSnack('Title and description cannot be empty');
                          return;
                        }

                        setState(() => isSaving = true);

                        final questionId = ref
                            .read(getQuestionControllerProvider)
                            .value
                            ?.id;

                        if (questionId == null) return;

                        await ref
                            .read(editQuestionControllerProvider.notifier)
                            .editQuestion(
                              id: questionId,
                              title: titleController.text.trim(),
                              description: descController.text.trim(),
                              tags: tags,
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