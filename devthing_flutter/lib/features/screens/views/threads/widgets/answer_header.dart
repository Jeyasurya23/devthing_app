import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class AnswersHeader extends StatelessWidget {
  final int count;
  final String selectedSort;
  final ValueChanged<String> onSortChanged;

  const AnswersHeader({
    super.key,
    required this.count,
    required this.selectedSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          '$count ${count == 1 ? 'answer' : 'answers'}',
          style: AppTypography.body1(context.colors.text1)
              .copyWith(fontWeight: FontWeight.w600),
        ),
        const Spacer(),
        PopupMenuButton<String>(
          onSelected: onSortChanged,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          itemBuilder: (context) => [
            PopupMenuItem(value: AppStrings.top, child: const Text('Top')),
            const PopupMenuItem(value: 'Newest', child: Text('Newest')),
          ],
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: context.colors.surface2,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: context.colors.border, width: .5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.sort_rounded, size: 15, color: context.colors.text2),
                const SizedBox(width: 5),
                Text(
                  selectedSort,
                  style: AppTypography.body3(context.colors.text2)
                      .copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 2),
                Icon(Icons.keyboard_arrow_down_rounded,
                    size: 16, color: context.colors.text2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}