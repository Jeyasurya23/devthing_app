import 'package:devthing/common/controller/init_controller.dart';
import 'package:devthing/common/provider/auth.dart';
import 'package:devthing/common/provider/connectivity_provider.dart';
import 'package:devthing/common/service/shared_preferences_service.dart';
import 'package:devthing/common/routes/auth_router.dart';
import 'package:devthing/common/routes/router.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/startup/onboarding.dart';
import 'package:devthing/features/startup/splash_screen.dart';
import 'package:devthing/features/widgets/no_internet_screen.dart';
import 'package:devthing/common/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum AppStage { splash, onboarding, router }

class AppInitializer extends ConsumerStatefulWidget {
  const AppInitializer({super.key});

  @override
  ConsumerState<AppInitializer> createState() => _AppInitializerState();
}

class _AppInitializerState extends ConsumerState<AppInitializer> {
  AppStage _stage = AppStage.splash;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await ref.read(initControllerProvider).init();
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    if (!SharedPreferencesService.isOnboardingCompleted()) {
      setState(() => _stage = AppStage.onboarding);
      return;
    }

    setState(() => _stage = AppStage.router);
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeProvider);

    if (_stage == AppStage.splash) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        home: const SplashScreen(),
      );
    }

    if (_stage == AppStage.onboarding) {
      final isConnected = ref.watch(connectivityNotifierProvider);

      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        themeAnimationDuration: const Duration(milliseconds: 150),
        themeAnimationCurve: Curves.easeInOut,
        home: !isConnected
            ? NoInternetScreen(
                onRetry: () =>
                    ref.read(connectivityNotifierProvider.notifier).retry(),
              )
            : OnboardingScreen(
                onFinished: () {
                  SharedPreferencesService.setOnboardingCompleted(true);
                  setState(() => _stage = AppStage.router);
                },
              ),
      );
    }

    final isConnected = ref.watch(connectivityNotifierProvider);
    final auth = ref.watch(currentAuthProvider);

    if (!isConnected) {
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        home: NoInternetScreen(
          onRetry: () =>
              ref.read(connectivityNotifierProvider.notifier).retry(),
        ),
      );
    }

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      key: ValueKey(auth == null ? "auth" : "main"),
      routerConfig: auth == null
          ? ref.watch(authRouterProvider)
          : ref.watch(routerProvider),
    );
  }
}