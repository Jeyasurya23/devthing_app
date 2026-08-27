import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class SearchEmptyState extends StatelessWidget {
  const SearchEmptyState({super.key, required this.searchController});

  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 72, color: context.colors.text3),

          const SizedBox(height: 16),

          Text(
            AppStrings.noResultsFound,
            style: AppTypography.heading3(context.colors.text1),
          ),

          const SizedBox(height: 8),

          Text(
            AppStrings.noResultsFoundSubTitle,
            textAlign: TextAlign.center,
            style: AppTypography.body1(context.colors.text2),
          ),

          const SizedBox(height: 20),

          FilledButton(
            onPressed: () {
              searchController.clear();
            },

            child: const Text(AppStrings.clearSearch),
          ),
        ],
      ),
    );
  }
}