import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class TechStackLegendItem extends StatelessWidget {
  const TechStackLegendItem({
    super.key,
    required this.color,
    required this.title,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final Color color;
  final String title;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: .35)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 5,
              backgroundColor: color,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                title,
                style: AppTypography.body2(
                  context.colors.text1,
                ),
              ),
            ),

            Text(
              '$count',
              style: AppTypography.body2(
                context.colors.text2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}