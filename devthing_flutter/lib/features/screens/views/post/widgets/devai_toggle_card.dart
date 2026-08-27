import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/post/widgets/devai_details.dart';
import 'package:flutter/material.dart';

class DevAiToggleCard extends StatelessWidget {
  const DevAiToggleCard({
    super.key,
    required this.devAiLimit,
    required this.devAiUsed,
    required this.canUseDevAi,
    required this.isSwitched,
    required this.onToggle,
  });

  final int devAiLimit;
  final int devAiUsed;
  final bool canUseDevAi;
  final bool isSwitched;
  final void Function(bool)? onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: context.colors.surface2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            DevAiDetails(
              devAiLimit: devAiLimit,
              devAiUsed: devAiUsed,
              canUseDevAi: canUseDevAi,
            ),
            const Spacer(),
            Switch(
              value: isSwitched,
              inactiveThumbColor: context.colors.accent,
              trackOutlineColor:
                  WidgetStateProperty.all(context.colors.accent),
              onChanged: onToggle,
            ),
          ],
        ),
      ),
    );
  }
}