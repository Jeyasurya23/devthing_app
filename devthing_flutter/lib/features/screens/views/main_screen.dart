import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/home_tab_provider.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/controllers/question_controller.dart';
import 'package:devthing/features/screens/views/dashboard/dashboard_screen.dart';
import 'package:devthing/features/screens/views/home/home_screen.dart';
import 'package:devthing/features/screens/views/notifications/controller/notification_controller.dart';
import 'package:devthing/features/screens/views/profile/profile_screen.dart';
import 'package:devthing/features/screens/views/progress/progress_screen.dart';
import 'package:devthing/features/screens/views/search/controller/search_controller.dart';
import 'package:devthing/features/screens/views/search/views/search_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> with RouteAware {
  late final PageController _pageController;

  bool _isAnimating = false;
  bool _isProgrammaticScroll = false;

  final List<Widget> _pages = const [
    RepaintBoundary(child: HomeScreen()),
    RepaintBoundary(child: SearchScreen()),
    RepaintBoundary(child: DashboardScreen()),
    RepaintBoundary(child: ProgressScreen()),
    RepaintBoundary(child: ProfileScreen()),
  ];

  final List<IconData> _selectedIcons = const [
    Icons.grid_view_rounded,
    Icons.manage_search_rounded,
    Icons.bar_chart_sharp,
    Icons.workspace_premium_rounded,
    Icons.account_circle_rounded,
  ];

  final List<IconData> _unselectedIcons = const [
    Icons.grid_view_outlined,
    Icons.manage_search_outlined,
    Icons.bar_chart_sharp,
    Icons.workspace_premium_outlined,
    Icons.account_circle_outlined,
  ];

  @override
  void initState() {
    super.initState();

    _pageController = PageController(initialPage: 0, keepPage: true);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;

      ref.read(homeTabProvider.notifier).reset();
    });

    ref.listenManual<int>(homeTabProvider, (_, next) async {
      if (!_pageController.hasClients) return;
      if (_isAnimating) return;

      final current = _pageController.page?.round() ?? 0;

      if (current == next) return;

      _isAnimating = true;
      _isProgrammaticScroll = true;

      try {
        await _pageController.animateToPage(
          next,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
        );
      } finally {
        _isAnimating = false;
        _isProgrammaticScroll = false;
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didPopNext() {
    ref.read(currentAuthProvider.notifier).fetchUser();
    ref.read(getMyQuestionsControllerProvider.notifier).getMyQuestions();
    ref
        .read(getAnsweredQuestionsControllerProvider.notifier)
        .getAnsweredQuestions();
    ref.read(trendingQuestionsControllerProvider.notifier).getTrending();
    final lastQuery = ref.read(searchControllerProvider.notifier).lastQuery;
    if (lastQuery != null && lastQuery.isNotEmpty) {
      ref.read(searchControllerProvider.notifier).search(lastQuery);
    }
    ref
        .read(notificationControllerProvider.notifier)
        .getNotifications(silent: true);
  }

  void _changePage(int index) {
    if (_isAnimating) return;

    final current = ref.read(homeTabProvider);

    if (current == index) return;

    ref.read(homeTabProvider.notifier).setTab(index);
  }

  @override
  Widget build(BuildContext context) {
    final currentPage = ref.watch(homeTabProvider.select((value) => value));

    return Scaffold(
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          splashFactory: NoSplash.splashFactory,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          hoverColor: Colors.transparent,
          canvasColor: context.colors.surface2,
        ),
        child: BottomNavigationBar(
          currentIndex: currentPage,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          iconSize: 28,
          selectedFontSize: 0,
          unselectedFontSize: 0,
          enableFeedback: false,
          onTap: _changePage,
          items: List.generate(
            _pages.length,
            (index) => BottomNavigationBarItem(
              icon: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeOutCubic,
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: FadeTransition(opacity: animation, child: child),
                  );
                },
                child: Icon(
                  currentPage == index
                      ? _selectedIcons[index]
                      : _unselectedIcons[index],
                  key: ValueKey(currentPage == index),
                ),
              ),
              label: '',
            ),
          ),
        ),
      ),
      body: PageView(
        controller: _pageController,
        physics: const PageScrollPhysics(),
        allowImplicitScrolling: true,
        pageSnapping: true,
        onPageChanged: (index) {
          if (_isProgrammaticScroll) return;

          final current = ref.read(homeTabProvider);

          if (current != index) {
            ref.read(homeTabProvider.notifier).setTab(index);
          }
        },
        children: _pages,
      ),
    );
  }
}
