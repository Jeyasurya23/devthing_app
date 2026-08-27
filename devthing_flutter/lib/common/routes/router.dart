import 'package:devthing/common/routes/app_route_constants.dart';
//import 'package:devthing/common/routes/router_observer.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/screens/views/post/post_screen.dart';
import 'package:devthing/features/screens/views/profile/profile_screen.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/ai_details.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/change_email_screen.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/change_password.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/deactivate_account.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/delete_account.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/privacy_policy.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/terms_and_condition.dart';
import 'package:devthing/features/screens/models/question_model.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/theme_prefrences.dart';
import 'package:devthing/features/screens/views/threads/thread_screen.dart';
import 'package:devthing/features/widgets/verification_screen.dart';
import 'package:devthing/features/screens/views/main_screen.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/edit_profile_screen.dart';
import 'package:devthing/features/screens/views/notifications/views/notification_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'router.g.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

@Riverpod(keepAlive: false)
GoRouter router(Ref ref) => GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  //observers: [AppRouterObserver()],
  routes: [
    GoRoute(
      name: AppRouteConstants.homeRoute,
      path: '/',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.postRoute,
      path: '/post',
      builder: (context, state) => const PostScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.settingsRoute,
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.threadRoute,
      path: '/threads',
      builder: (context, state) {
        final card = state.extra as QuestionModel;
        return ThreadScreen(card: card);
      },
    ),
    GoRoute(
      name: AppRouteConstants.editProfile,
      path: '/edit-profile',
      builder: (context, state) => const EditProfileScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.notificationRoute,
      path: '/notification',
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.changeEmail,
      path: '/change-email',
      builder: (context, state) => const ChangeEmailScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.changePassword,
      path: '/change-password',
      builder: (context, state) => const ChangePasswordScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.deactivateAccount,
      path: '/deactivate-account',
      builder: (context, state) => const DeactivateAccount(),
    ),
    GoRoute(
      name: AppRouteConstants.deleteAccount,
      path: '/delete-account',
      builder: (context, state) => const DeleteAccount(),
    ),
    GoRoute(
      name: AppRouteConstants.privacyPolicy,
      path: '/privacy-policy',
      builder: (context, state) => const PrivacyPolicy(),
    ),
    GoRoute(
      name: AppRouteConstants.terms,
      path: '/terms',
      builder: (context, state) => const TermsAndConditionsScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.aiDetails,
      path: '/ai-details',
      builder: (context, state) => const AiDetailsScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.themePrefrence,
      path: '/theme',
      builder: (context, state) => const ThemePrefrences(),
    ),
    GoRoute(
      name: AppRouteConstants.verificationRoute,
      path: '/verification',
      builder: (context, state) {
        final args = state.extra as VerificationArgs;

        return VerificationScreen(args: args);
      },
    ),
    GoRoute(
      name: AppRouteConstants.userProfile,
      path: '/profile/:userId',
      builder: (context, state) {
        final userId = int.parse(state.pathParameters['userId']!);
        return ProfileScreen(userId: userId, showBackButton: (state.extra as bool?) ?? false,);
      },
    ),
  ],
);
