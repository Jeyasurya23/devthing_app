import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/features/screens/views/search/controller/search_controller.dart';
import 'package:devthing/features/screens/views/home/widgets/question_card.dart';
import 'package:devthing/features/screens/views/search/repository/recent_search_provider.dart';
import 'package:devthing/features/screens/views/search/views/search_screen_widgets/non_search_view.dart';
import 'package:devthing/features/screens/views/search/views/search_screen_widgets/search_bar.dart';
import 'package:devthing/features/screens/views/search/views/search_screen_widgets/search_empty_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    searchController.addListener(() => setState(() {}));

    // load trending and popular tags on mount
    Future.microtask(() {
      ref.read(trendingQuestionsControllerProvider.notifier).getTrending();
      ref.read(popularTagsControllerProvider.notifier).getPopularTags();
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final recentSearches = ref.watch(recentSearchProvider);
    final searchState = ref.watch(searchControllerProvider);
    final trendingState = ref.watch(trendingQuestionsControllerProvider);
    final popularTagsState = ref.watch(popularTagsControllerProvider);

    final isSearching = searchController.text.trim().isNotEmpty;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Column(
          children: [
            SearchInput(
              searchController: searchController,
              onSubmitted: (query) {
                ref.read(recentSearchProvider.notifier).addSearch(query);
                ref.read(searchControllerProvider.notifier).search(query);
              },
            ),
            const SizedBox(height: 8),
            Expanded(
              child: !isSearching
                  ? NonSearchView(
                      recentSearches: recentSearches,
                      searchController: searchController,
                      popularTags: popularTagsState.value ?? {},
                      trendingQuestions: trendingState.value ?? [],
                      onSearchTap: (query) {
                        searchController.text = query;
                        ref.read(searchControllerProvider.notifier).search(query);
                      },
                    )
                  : searchState.when(
                      loading: () => const Center(
                          child: CircularProgressIndicator()),
                      error: (e, _) => SearchEmptyState(
                          searchController: searchController),
                      data: (results) {
                        if (results == null || results.isEmpty) {
                          return SearchEmptyState(
                              searchController: searchController);
                        }
                        return ListView.builder(
                          itemCount: results.length,
                          itemBuilder: (context, index) {
                            final card = results[index];
                            return QuestionCard(
                              fullName: card.user.fullName,
                              username: card.user.username,
                              createdAt: card.createdAt.toString(),
                              hasAiAnswer: card.hasAiAnswer,
                              title: card.title,
                              tags: List<String>.from(card.tags),
                              answers: card.answers,
                              votes: card.votes,
                              onTap: () => context.pushNamed(
                                AppRouteConstants.threadRoute,
                                extra: card,
                              ), 
                              views: card.views,                              
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}