import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class ActivityFilterChip extends StatelessWidget {
  const ActivityFilterChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    final textColor = selected
        ? (isDark ? Colors.black : Colors.white)
        : (isDark ? Colors.white : Colors.black);

    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      selected: selected,
      onSelected: (_) => onTap(),
      showCheckmark: true,
      checkmarkColor: textColor,
      side: BorderSide(
        width: 2,
        color: context.colors.accent,
      ),
      backgroundColor: context.colors.bg,
      selectedColor: context.colors.accent,
      padding: const EdgeInsets.all(2),
    );
  }
}