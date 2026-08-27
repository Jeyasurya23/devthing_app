import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/auth/views/widgets/auth_headers.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController fullNameController = TextEditingController();

  final TextEditingController usernameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  final TextEditingController descriptionController = TextEditingController();

  bool isPasswordVisible = false;
  bool isConfirmPasswordVisible = false;

  final TextEditingController stackController = TextEditingController();

  final List<String> stacks = [];

  bool acceptTerms = false;

  @override
  void dispose() {
    fullNameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    descriptionController.dispose();
    stackController.dispose();
    super.dispose();
  }

  Future<void> createAccount() async {
    if (!_formKey.currentState!.validate()) return;

    if (!acceptTerms) {
      context.showSnack(AppStrings.msg, isError: true);
      return;
    }

    await ref
        .read(authControllerProvider.notifier)
        .signup(
          fullName: fullNameController.text.trim(),
          username: usernameController.text.trim().toLowerCase(),
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          description: descriptionController.text.trim(),
          techStacks: stacks,
          onSuccess: (response) {
            context.showSnack("Account created successfully. Please verify your email.");
            context.pushNamed(
              AppRouteConstants.verificationRoute,
              extra: VerificationArgs(
                email: response.email,
                flow: VerificationFlow.signup,
              ),
            );
          },
          onFailure: (message) {
            context.showSnack("Unable to create your account. Please try again.", isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  AuthHeader(
                    title: AppStrings.createAccount,
                    subtitle: AppStrings.signupSubtitle,
                  ),
                  const SizedBox(height: 30),
                  AuthTextField(
                    label: AppStrings.fullName,
                    hintText: AppStrings.fullNameHint,
                    controller: fullNameController,
                    validator: Validators.fullName,
                    prefixIcon: Icons.person_outline,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: AppStrings.username,
                    hintText: AppStrings.usernameHint,
                    controller: usernameController,
                    validator: Validators.username,
                    prefixIcon: Icons.alternate_email,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: AppStrings.email,
                    hintText: AppStrings.emailHint,
                    controller: emailController,
                    validator: Validators.email,
                    keyboardType: TextInputType.emailAddress,
                    autofillHints: const [AutofillHints.email],
                    prefixIcon: Icons.mail_outline,
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: AppStrings.password,
                    hintText: AppStrings.passwordHint,
                    controller: passwordController,
                    validator: Validators.password,
                    obscureText: !isPasswordVisible,
                    prefixIcon: Icons.lock_outline,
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
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  AuthTextField(
                    label: AppStrings.confirmPassword,
                    hintText: AppStrings.confirmPasswordHint,
                    controller: confirmPasswordController,
                    validator: (v) =>
                        Validators.confirmPassword(v, passwordController.text),
                    obscureText: !isConfirmPasswordVisible,
                    prefixIcon: Icons.lock_outline,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordVisible = !isConfirmPasswordVisible;
                        });
                      },
                      icon: Icon(
                        isConfirmPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      AppStrings.description,
                      style: AppTypography.body1(context.colors.text2),
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: descriptionController,
                    validator: (v) => Validators.required(v),
                    textInputAction: TextInputAction.next,
                    maxLines: 4,
                    maxLength: 300,
                    decoration: InputDecoration(
                      hintText: AppStrings.descriptionContent,
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: AlignmentGeometry.centerLeft,
                    child: Text(
                      AppStrings.techStack,
                      style: AppTypography.body1(context.colors.text2),
                    ),
                  ),

                  const SizedBox(height: 6),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: stackController,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          hintText: AppStrings.techStackHint,
                        ),
                        onFieldSubmitted: (value) {
                          final stack = value.trim().toUpperCase();

                          if (stack.isNotEmpty && !stacks.contains(stack)) {
                            setState(() {
                              stacks.add(stack);
                            });
                          }

                          stackController.clear();
                        },
                      ),

                      const SizedBox(height: 12),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(stacks.length, (index) {
                          final stack = stacks[index];

                          final color = AppColors
                              .tagColors[index % AppColors.tagColors.length];

                          final bgColor =
                              AppColors.tagBgColors[index %
                                  AppColors.tagBgColors.length];

                          return Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: bgColor,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: bgColor, width: 2),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(stack, style: AppTypography.body2(color)),
                                const SizedBox(width: 6),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      stacks.removeAt(index);
                                    });
                                  },
                                  child: Icon(
                                    Icons.close,
                                    size: 16,
                                    color: color,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: acceptTerms,
                        onChanged: (value) {
                          setState(() {
                            acceptTerms = value ?? false;
                          });
                        },
                      ),

                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: AppTypography.body2(context.colors.text2),
                            children: [
                              const TextSpan(text: AppStrings.agree),

                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () {
                                    context.pushNamed(AppRouteConstants.terms);
                                  },
                                  child: Text(
                                    AppStrings.termsAndCondition,
                                    style:
                                        AppTypography.body2(
                                          context.colors.accent,
                                        ).copyWith(
                                          decoration: TextDecoration.underline,
                                          decorationColor:
                                              context.colors.accent,
                                        ),
                                  ),
                                ),
                              ),

                              const TextSpan(text: AppStrings.and),

                              WidgetSpan(
                                child: GestureDetector(
                                  onTap: () {
                                    context.pushNamed(
                                      AppRouteConstants.privacyPolicy,
                                    );
                                  },
                                  child: Text(
                                    AppStrings.privacyPolicy,
                                    style:
                                        AppTypography.body2(
                                          context.colors.accent,
                                        ).copyWith(
                                          decoration: TextDecoration.underline,
                                          decorationColor:
                                              context.colors.accent,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Consumer(
                    builder: (context, ref, child) {
                      final loading = ref.watch(authControllerProvider);
                      return SizedBox(
                        width: double.infinity,
                        child: AppButton(
                          text: AppStrings.createAccount,
                          isLoading: loading,
                          onPressed: loading ? null : createAccount,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.alreadyHaveAccount,
                        style: AppTypography.body1(context.colors.text2),
                      ),
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        child: Text(
                          AppStrings.login,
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
