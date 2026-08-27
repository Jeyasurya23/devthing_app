import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class DashboardDevAiCard extends StatelessWidget {
  const DashboardDevAiCard({
    super.key,
    required this.used,
    required this.total,
    this.subscription = 'FREE',
    this.showUpgradeButton = false,
    this.enableUpgrade = false,
    this.onUpgrade,
  });

  final int used;
  final int total;
  final String subscription;
   final bool showUpgradeButton;
  final bool enableUpgrade;
  final VoidCallback? onUpgrade;

  @override
  Widget build(BuildContext context) {
    final remaining = (total - used).clamp(0, total);
    final progress = total == 0 ? 0.0 : used / total;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DevAI Assistant',
            style: AppTypography.heading2(context.colors.text1),
          ),
          const SizedBox(height: 4),
          Text(
            'Monitor your AI usage and available requests.',
            style: AppTypography.body2(context.colors.text2),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: context.colors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: context.colors.border,
                width: .5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Header
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: context.colors.accent.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        color: context.colors.accent,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'DevAI',
                        style: AppTypography.heading3(
                          context.colors.text1,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        subscription,
                        style: AppTypography.body3(
                          AppColors.success,
                        ).copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                Text(
                  '$used / $total Requests Used',
                  style: AppTypography.heading3(
                    context.colors.text1,
                  ),
                ),

                const SizedBox(height: 12),

                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: context.colors.border,
                    valueColor: AlwaysStoppedAnimation(
                      context.colors.accent,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  '$remaining requests remaining',
                  style: AppTypography.body2(
                    context.colors.text2,
                  ),
                ),

                const SizedBox(height: 12),

                if (showUpgradeButton) ...[
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onUpgrade,
                      icon: const Icon(Icons.workspace_premium_outlined),
                      label: const Text('Upgrade Plan'),
                    ),
                  ),
                ],

                if (!enableUpgrade) ...[
                  const SizedBox(height: 8),
                  Center(
                    child: Text(
                      'Premium plans coming soon',
                      style: AppTypography.body3(
                        context.colors.text2,
                      ),
                    ),
                  ),
                ]
              ],
            ),
          ),
        ],
      ),
    );
  }
}