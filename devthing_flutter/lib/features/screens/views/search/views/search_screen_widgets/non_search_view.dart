import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/screens/views/search/repository/recent_search_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class NonSearchView extends ConsumerWidget {
  const NonSearchView({
    super.key,
    required this.recentSearches,
    required this.searchController,
    required this.popularTags,
    required this.trendingQuestions,
    required this.onSearchTap,
  });

  final List<String> recentSearches;
  final TextEditingController searchController;
  final Map<String, int> popularTags;
  final List<QuestionModel> trendingQuestions;
  final void Function(String query) onSearchTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView(
      children: [
        if (recentSearches.isNotEmpty) ...[
          Row(
            children: [
              Text(
                AppStrings.recentSearch,
                style: AppTypography.heading3(context.colors.text1),
              ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  ref.read(recentSearchProvider.notifier).clearAll();
                },
                child: const Text("Clear"),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: recentSearches.map((search) {
              return InputChip(
                label: Text(search),
                labelStyle: AppTypography.body2(context.colors.text1),
                backgroundColor: context.colors.surface,
                side: BorderSide(color: context.colors.accentDim),
                deleteIcon: Icon(
                  Icons.close,
                  size: 18,
                  color: context.colors.text2,
                ),
                onPressed: () {
                  searchController.text = search;
                },
                onDeleted: () {
                  ref.read(recentSearchProvider.notifier).removeSearch(search);
                },
              );
            }).toList(),
          ),

          const SizedBox(height: 28),
        ],

        Text(
          AppStrings.popularTags,
          style: AppTypography.heading3(context.colors.text1),
        ),

        const SizedBox(height: 12),

        if (popularTags.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: popularTags.entries.toList().asMap().entries.map((entry) {
              final index = entry.key;
              final tag = entry.value.key;
              final count = entry.value.value;

              return GestureDetector(
                onTap: () => onSearchTap(tag),
                child: Chip(
                  backgroundColor: AppColors
                      .tagBgColors[index % AppColors.tagBgColors.length],
                  side: BorderSide(
                    color: AppColors
                        .tagBgColors[index % AppColors.tagBgColors.length],
                    width: 2,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  label: Text(
                    '$tag ($count)',
                    style: AppTypography.body2(
                      AppColors.tagColors[index % AppColors.tagColors.length],
                    ),
                  ),
                ),
              );
            }).toList(),
          )
        else
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 60),
              child: Text(
                'No popular tags available',
                style: AppTypography.body2(context.colors.text3),
              ),
            ),
          ),

        const SizedBox(height: 28),

        Row(
          children: [
            Text(
              AppStrings.trendingQuestions,
              style: AppTypography.heading3(context.colors.text1),
            ),
            const Spacer(),
            Text(
              AppStrings.topVotes,
              style: AppTypography.body2(context.colors.text2),
            ),
          ],
        ),

        const SizedBox(height: 12),

        if (trendingQuestions.isNotEmpty)
          ...trendingQuestions.map((question) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              color: context.colors.surface,
              child: ListTile(
                onTap: () {
                  context.pushNamed(
                    AppRouteConstants.threadRoute,
                    extra: question,
                  );
                },
                leading: Icon(
                  Icons.local_fire_department_rounded,
                  color: context.colors.accent,
                ),
                title: Text(
                  question.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text('${question.answers} ${AppStrings.answers}'),
                ),
                trailing: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.accentDim,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${question.votes}',
                    style: AppTypography.body2(context.colors.accent),
                  ),
                ),
              ),
            );
          })
        else
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 200),
              child: Text(
                'No trending questions available',
                style: AppTypography.body2(context.colors.text3),
              ),
            ),
          ),
      ],
    );
  }
}
