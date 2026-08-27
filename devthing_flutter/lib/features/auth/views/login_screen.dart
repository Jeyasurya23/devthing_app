import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/home_tab_provider.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/auth/views/widgets/auth_headers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> login() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  await ref
      .read(authControllerProvider.notifier)
      .login(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        onSuccess: (_) {

          if (!mounted) return;
          context.showSnack(AppStrings.loginSuccess);
        },
        onFailure: (message) async {
          if (!mounted) return;

          if (message == "EMAIL_NOT_VERIFIED") {
            context.pushNamed(
              AppRouteConstants.verificationRoute,
              extra: VerificationArgs(
                email: emailController.text.trim(),
                flow: VerificationFlow.login,
              ),
            );
            return;
          }

          if (message == "ACCOUNT_DEACTIVATED") {

            final shouldReactivate = await showDialog<bool>(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return AlertDialog(
                  title: Text(
                    "Account Deactivated",
                    style: AppTypography.body1(context.colors.text1),
                  ),
                  content: Text(
                    "Your account has been deactivated.\nWould you like to reactivate it?",
                    style: AppTypography.body2(context.colors.text2),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("No"),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Yes"),
                    ),
                  ],
                );
              },
            );

            if (!mounted) return;

            if (shouldReactivate != true) {
              return;
            }

            await ref
                .read(authControllerProvider.notifier)
                .reactivateAccount(
                  email: emailController.text.trim(),
                  password: passwordController.text.trim(),
                  onSuccess: () {
                    context.showSnack("Account reactivated successfully.");
                    login();
                    ref.read(homeTabProvider.notifier).reset();
                  },
                  onFailure: (error) {

                    context.showSnack(
                      "Unable to reactivate your account. Please try again later.",
                      isError: true,
                    );
                  },
                );

            return;
          }

          context.showSnack(
            AppStrings.loginFailed,
            isError: true,
          );
        },
      );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AuthHeader(
                    title: AppStrings.welcomeBack,
                    subtitle: AppStrings.loginSubtitle,
                  ),
                  const SizedBox(height: 40),
                  Text(
                    AppStrings.email,
                    style: AppTypography.body1(context.colors.text2),
                  ),

                  const SizedBox(height: 6),

                  TextFormField(
                    controller: emailController,
                    validator: (v) => Validators.email(v),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.email],
                    decoration: InputDecoration(
                      hintText: AppStrings.emailHint,
                      prefixIcon: const Icon(Icons.mail_outline_outlined),
                      prefixIconColor: context.colors.text2,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Text(
                    AppStrings.password,
                    style: AppTypography.body1(context.colors.text2),
                  ),

                  const SizedBox(height: 6),

                  TextFormField(
                    controller: passwordController,
                    validator: (v) => Validators.password(v),
                    obscureText: !isPasswordVisible,
                    textInputAction: TextInputAction.done,
                    decoration: InputDecoration(
                      hintText: AppStrings.passwordHint,
                      prefixIcon: const Icon(Icons.lock_outline),
                      prefixIconColor: context.colors.text2,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible = !isPasswordVisible;
                          });
                        },
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: context.colors.text2,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Align(
                    alignment: AlignmentGeometry.centerRight,
                    child: TextButton(
                      onPressed: () {
                        context.pushNamed(
                          AppRouteConstants.forgotPasswordRoute,
                        );
                      },
                      child: Text(AppStrings.forgotPassword),
                    ),
                  ),

                  const SizedBox(height: 8),

                  Consumer(
                    builder: (context, ref, child) {
                      final loading = ref.watch(authControllerProvider);
                      return SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          text: AppStrings.login,
                          isLoading: loading,
                          onPressed: loading ? null : login,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(child: Divider(color: context.colors.text2)),
                      const SizedBox(width: 12),
                      Text(
                        AppStrings.continueWith,
                        style: AppTypography.body2(context.colors.text2),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Divider(color: context.colors.text2)),
                    ],
                  ),

                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: AppButtonImage(
                      text: AppStrings.continueWithGoogle,
                      onPressed: () async {
                        await ref
                            .read(authControllerProvider.notifier)
                            .loginWithGoogle(
                              onSuccess: (_) {
                                if (!mounted) return;
                                context.showSnack('Logged in with Google');
                              },
                              onFailure: (message) {
                                if (!mounted) return;
                                context.showSnack("Unable to sign in with Google. Please try again later.", isError: true);
                              },
                            );
                      },
                      image: 'assets/images/google_logo.png',
                      color: context.colors.accentDim,
                      darkButtonColor: Colors.white,
                      buttonColor: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: AppButtonImage(
                      text: AppStrings.continueWithGithub,
                      onPressed: () async {
                        await ref
                            .read(authControllerProvider.notifier)
                            .loginWithGithub(
                              onSuccess: (_) {
                                if (!mounted) return;
                                context.showSnack('Logged in with GitHub');
                              },
                              onFailure: (message) {
                                if (!mounted) return;
                                context.showSnack("Unable to sign in with Github. Please try again later.", isError: true);
                              },
                            );
                      },
                      image: 'assets/images/github_logo.png',
                      color: context.colors.accentDim,
                      darkButtonColor: Colors.white,
                      buttonColor: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.dontHaveAccount,
                        style: AppTypography.body1(context.colors.text2),
                      ),
                      TextButton(
                        onPressed: () {
                          context.pushNamed(AppRouteConstants.signupRoute);
                        },
                        child: Text(
                          AppStrings.signup,
                          style: AppTypography.body2(context.colors.accent)
                              .copyWith(
                                decoration: TextDecoration.underline,
                                decorationColor: context.colors.accent,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
