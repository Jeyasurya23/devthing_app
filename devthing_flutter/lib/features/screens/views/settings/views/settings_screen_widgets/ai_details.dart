import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AiDetailsScreen extends ConsumerWidget {
  const AiDetailsScreen({super.key});

  static const int freeLimit = 5;

  @override
  Widget build(BuildContext context,WidgetRef ref) {

    final user = ref.read(currentUserProvider)!;

    final int used = user.devAiUsed;

    final int remaining = freeLimit - used;

    final double progress = used / freeLimit;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.aiDetails,
          style: AppTypography.heading3(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 12),

              CircleAvatar(
                radius: 36,
                backgroundColor: context.colors.accentDim,
                child: Icon(
                  Icons.auto_awesome,
                  size: 32,
                  color: context.colors.accent,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                AppStrings.devAi,
                style: AppTypography.heading2(context.colors.text1),
              ),

              const SizedBox(height: 4),

              Text(
                AppStrings.devAiSubtitle,
                style: AppTypography.body2(context.colors.text2),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.yourAiUsage,
                          style: AppTypography.body3(context.colors.text2),
                        ),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: context.colors.accentDim,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            AppStrings.freePlan,
                            style: AppTypography.body3(context.colors.accent),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: remaining.toString(),
                            style: AppTypography.heading1(
                              context.colors.accent,
                            ),
                          ),
                          TextSpan(
                            text:
                                ' / $freeLimit ${AppStrings.freeAnswersRemaining}',
                            style: AppTypography.body2(context.colors.text2),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 6,
                      borderRadius: BorderRadius.circular(20),
                      backgroundColor: Colors.grey[800],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$used ${AppStrings.used}',
                          style: AppTypography.body3(context.colors.text2),
                        ),
                        Text(
                          '$freeLimit ${AppStrings.total}',
                          style: AppTypography.body3(context.colors.text2),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // Row(
                    //   children: [
                    //     Icon(
                    //       Icons.refresh,
                    //       size: 16,
                    //       color: context.colors.accent,
                    //     ),
                    //     const SizedBox(width: 6),
                    //     Text(
                    //       AppStrings.freeAnswersReset,
                    //       style: AppTypography.body2(context.colors.accent),
                    //     ),
                    //   ],
                    // ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.howDevAiWorks,
                      style: AppTypography.body3(context.colors.text2),
                    ),

                    const SizedBox(height: 16),

                    _featureTile(
                      context,
                      Icons.description_outlined,
                      AppStrings.questionPosted,
                      AppStrings.questionPostedDesc,
                    ),

                    const SizedBox(height: 14),

                    _featureTile(
                      context,
                      Icons.auto_awesome,
                      AppStrings.aiGeneratesAnswer,
                      AppStrings.aiGeneratesAnswerDesc,
                    ),

                    const SizedBox(height: 14),

                    _featureTile(
                      context,
                      Icons.forum_outlined,
                      AppStrings.communityFollows,
                      AppStrings.communityFollowsDesc,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.upgradePlan,
                          style: AppTypography.body3(context.colors.text2),
                        ),
                        Chip(label: Text(AppStrings.comingSoon)),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Text(
                      AppStrings.devAiPro,
                      style: AppTypography.heading3(context.colors.text1),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      '\$4.99 /month',
                      style: AppTypography.body1(context.colors.text2),
                    ),

                    const SizedBox(height: 16),
                    ListTile(
                      leading: const Icon(Icons.check),
                      title: Text(AppStrings.unlimitedAiAnswers),
                      minTileHeight: 10,
                    ),
                    ListTile(
                      leading: const Icon(Icons.check),
                      title: Text(AppStrings.priorityResponses),
                      minTileHeight: 10,
                    ),
                    ListTile(
                      leading: const Icon(Icons.check),
                      title: Text(AppStrings.earlyAccess),
                      minTileHeight: 10,
                    ),

                    const SizedBox(height: 12),

                    Text(AppStrings.notAvailableYet),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.importantNotes,
                      style: AppTypography.heading3(Colors.amber),
                    ),
                    const SizedBox(height: 12),

                    _buildBulletPoint(AppStrings.note1),
                    const SizedBox(height: 8),

                    _buildBulletPoint(AppStrings.note2),
                    const SizedBox(height: 8),

                    _buildBulletPoint(AppStrings.note3),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureTile(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: context.colors.accent),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: AppTypography.body1(context.colors.text1)),
              const SizedBox(height: 2),
              Text(subtitle, style: AppTypography.body2(context.colors.text2)),
            ],
          ),
        ),
      ],
    );
  }
}

Widget _buildBulletPoint(String text) {
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        '•',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.amber,
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(text),
      ),
    ],
  );
}