import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SearchInput extends ConsumerWidget {
  final TextEditingController searchController;
  final void Function(String query) onSubmitted;
  const SearchInput({super.key, required this.searchController, required this.onSubmitted,});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TextField(
      controller: searchController,
      onSubmitted: onSubmitted,
      decoration: InputDecoration(
        hintText: AppStrings.search,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: searchController.text.isNotEmpty
            ? IconButton(
                icon: Icon(Icons.cancel_outlined, color: context.colors.accent),
                onPressed: () {
                  searchController.clear();
                },
              )
            : null,
      ),
    );
  }
}