import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/controller/settings_controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TermsAndConditionsScreen extends ConsumerStatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  ConsumerState<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState
    extends ConsumerState<TermsAndConditionsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(termsControllerProvider.notifier).getTermsAndConditions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(termsControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.termsAndConditions,
          style: AppTypography.heading3(context.colors.text1),
        ),
      ),
      body: state.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: context.colors.text2),
              const SizedBox(height: 12),
              Text(
                "Something went wrong",
                style: AppTypography.body2(context.colors.text2),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        data: (terms) {
          if (terms == null) return const SizedBox();

          final sections = terms.sections;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.colors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: context.colors.accentDim,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            Icons.gavel_outlined,
                            color: context.colors.accent,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                terms.title,
                                style: AppTypography.heading3(
                                  context.colors.text1,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${AppStrings.lastUpdated} ${terms.lastUpdated}',
                                style: AppTypography.body3(
                                  context.colors.text2,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  ...sections.map(
                    (section) => TermsCard(
                      title: section.title,
                      content: section.content,
                      points: List<String>.from(section.points),
                      type: section.type ?? 'normal',
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class TermsCard extends StatelessWidget {
  final String title;
  final String content;
  final List<String> points;
  final String type;

  const TermsCard({
    super.key,
    required this.title,
    required this.content,
    required this.points,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    Color badgeColor = context.colors.accent;
    Color badgeBg = context.colors.accentDim;

    if (type == 'danger') {
      badgeColor = Colors.red;
      badgeBg = Colors.red.withValues(alpha: 0.12);
    }

    if (type == 'success') {
      badgeColor = Colors.green;
      badgeBg = Colors.green.withValues(alpha: 0.12);
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTypography.heading3(context.colors.text1)),
          const SizedBox(height: 10),
          Text(content, style: AppTypography.body2(context.colors.text2)),
          if (points.isNotEmpty) ...[
            const SizedBox(height: 12),
            ...points.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      type == 'danger' ? Icons.close : Icons.check_circle,
                      size: 14,
                      color: badgeColor,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        point,
                        style: AppTypography.body2(context.colors.text2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (type == 'success' && points.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.auto_awesome, color: badgeColor, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      points.first,
                      style: AppTypography.body2(badgeColor),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
