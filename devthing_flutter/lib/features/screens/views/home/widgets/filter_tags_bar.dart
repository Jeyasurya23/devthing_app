import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class FilterTagsBar extends StatelessWidget {
  const FilterTagsBar({
    super.key,
    required this.filterTags,
    required this.selectedTag,
    required this.onTagSelected,
  });

  final List<String> filterTags;
  final String selectedTag;
  final void Function(String tag) onTagSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final colors = theme.extension<AppColorExtension>()!;
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filterTags.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, index) {
          final tag = filterTags[index];
          final isSelected = selectedTag == tag;

          return GestureDetector(
            onTap: () => onTagSelected(tag),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: isSelected ? colors.accent : colors.surface2,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                tag,
                style: TextStyle(
                  color: isSelected
                      ? (isDark ? Colors.black : Colors.white)
                      : colors.text2,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
