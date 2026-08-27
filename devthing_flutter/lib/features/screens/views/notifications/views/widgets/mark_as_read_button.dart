import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class MarkAsReadButton extends StatelessWidget {
  final VoidCallback onTap;
  final bool compact;

  const MarkAsReadButton({
    super.key,
    required this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Mark as read',
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 8 : 10,
              vertical: compact ? 4 : 5,
            ),
            decoration: BoxDecoration(
              color: context.colors.accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: context.colors.accent.withValues(alpha: 0.25),
                width: 0.5,
              ),
            ),
            child: Text(
              'Mark',
              style: TextStyle(
                color: context.colors.accent,
                fontSize: compact ? 11 : 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}