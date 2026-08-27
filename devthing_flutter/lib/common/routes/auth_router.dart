import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/routes/router.dart';
//import 'package:devthing/common/routes/router_observer.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/auth/views/forgot_password_screen.dart';
import 'package:devthing/features/auth/views/login_screen.dart';
import 'package:devthing/features/auth/views/signup_screen.dart';
import 'package:devthing/features/widgets/verification_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter authRouter(Ref ref) => GoRouter(
  initialLocation: '/login',
  navigatorKey: rootNavigatorKey,
  //observers: [AppRouterObserver(),],
  routes: [
    GoRoute(
      name: AppRouteConstants.loginRoute,
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.signupRoute,
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.forgotPasswordRoute,
      path: '/forgotpassword',
      builder: (context, state) => const ForgotPasswordScreen(),
    ),
    GoRoute(
      name: AppRouteConstants.verificationRoute,
      path: '/verification',
      builder: (context, state) {
        final args = state.extra as VerificationArgs;

        return VerificationScreen(args: args);
      },
    ),
  ],
);
