import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/controller/settings_controller/settings_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PrivacyPolicy extends ConsumerStatefulWidget {
  const PrivacyPolicy({super.key});

  @override
  ConsumerState<PrivacyPolicy> createState() => _PrivacyPolicyState();
}

class _PrivacyPolicyState extends ConsumerState<PrivacyPolicy> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () =>
          ref.read(privacyPolicyControllerProvider.notifier).getPrivacyPolicy(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(privacyPolicyControllerProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.privacyPolicy,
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
        data: (policy) {
          if (policy == null) return const SizedBox();

          final sections = policy.sections;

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
                            Icons.policy_outlined,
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
                                policy.title,
                                style: AppTypography.heading3(
                                  context.colors.text1,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${AppStrings.lastUpdated} ${policy.lastUpdated}',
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
                    (section) => PrivacyPolicyCard(
                      title: section.title,
                      content: section.content,
                      points: List<String>.from(section.points),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: context.colors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.email_outlined,
                          color: context.colors.accent,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            policy.contactEmail,
                            style: AppTypography.body2(context.colors.accent),
                          ),
                        ),
                      ],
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

class PrivacyPolicyCard extends StatelessWidget {
  final String title;
  final String content;
  final List<String> points;

  const PrivacyPolicyCard({
    super.key,
    required this.title,
    required this.content,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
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
                      Icons.check_circle,
                      size: 14,
                      color: context.colors.accent,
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
        ],
      ),
    );
  }
}
