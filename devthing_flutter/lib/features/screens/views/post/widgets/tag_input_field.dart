import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:flutter/material.dart';

class TagInputField extends StatelessWidget {
  const TagInputField({
    super.key,
    required this.stackController,
    required this.stacks,
    required this.onTagAdded,
    required this.onTagRemoved,
  });

  final TextEditingController stackController;
  final List<String> stacks;
  final void Function(String tag) onTagAdded;
  final void Function(int index) onTagRemoved;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: stackController,
          textInputAction: TextInputAction.done,
          maxLines: 1,
          decoration: const InputDecoration(
            hintText: AppStrings.relatedTechnologiesHint,
          ),
          onFieldSubmitted: (value) {
            final tag = value.trim().toUpperCase();
            if (tag.isNotEmpty && !stacks.contains(tag)) {
              onTagAdded(tag);
            }
            stackController.clear();
          },
        ),
        if (stacks.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(stacks.length, (index) {
              final tag = stacks[index];
              final color =
                  AppColors.tagColors[index % AppColors.tagColors.length];
              final bgColor =
                  AppColors.tagBgColors[index % AppColors.tagBgColors.length];

              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: bgColor, width: 2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(tag, style: AppTypography.body2(color)),
                    const SizedBox(width: 6),
                    GestureDetector(
                      onTap: () => onTagRemoved(index),
                      child: Icon(Icons.close, size: 16, color: color),
                    ),
                  ],
                ),
              );
            }),
          ),
        ],
      ],
    );
  }
}