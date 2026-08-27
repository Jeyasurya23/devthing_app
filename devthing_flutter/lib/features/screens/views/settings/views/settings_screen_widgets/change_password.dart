import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChangePasswordScreen extends ConsumerStatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  ConsumerState<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends ConsumerState<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  final currentPasswordController = TextEditingController();

  final newPasswordController = TextEditingController();

  final confirmPasswordController = TextEditingController();

  bool _loading = false;

  bool obscureCurrent = true;
  bool obscureNew = true;
  bool obscureConfirm = true;

  bool hasMinLength = false;
  bool hasUppercase = false;
  bool hasNumber = false;
  bool hasSpecialChar = false;

  String strength = AppStrings.weak;

  @override
  void dispose() {
    currentPasswordController.dispose();
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _checkPasswordStrength(String value) {
    setState(() {
      hasMinLength = value.length >= 8;
      hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
      hasNumber = RegExp(r'[0-9]').hasMatch(value);
      hasSpecialChar = RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value);

      final score = [
        hasMinLength,
        hasUppercase,
        hasNumber,
        hasSpecialChar,
      ].where((e) => e).length;

      if (score <= 1) {
        strength = AppStrings.weak;
      } else if (score <= 3) {
        strength = AppStrings.medium;
      } else {
        strength = AppStrings.strong;
      }
    });
  }

  double get strengthValue {
    final score = [
      hasMinLength,
      hasUppercase,
      hasNumber,
      hasSpecialChar,
    ].where((e) => e).length;

    return score / 4;
  }

  Color strengthColor(BuildContext context) {
    switch (strength) {
      case 'Strong':
        return context.colors.accent;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  Future<void> _updatePassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (newPasswordController.text != confirmPasswordController.text) {
      context.showSnack(AppStrings.passwordsDoNotMatch, isError: true);
      return;
    }

    setState(() {
      _loading = true;
    });

    await ref
        .read(authControllerProvider.notifier)
        .changePassword(
          oldPassword: currentPasswordController.text.trim(),
          newPassword: newPasswordController.text.trim(),

          onSuccess: () {

            if (!mounted) return;

            setState(() {
              _loading = false;
            });

            context.showSnack(AppStrings.passwordUpdated);

            context.pop();
          },

          onFailure: (message) {
            if (!mounted) return;

            setState(() {
              _loading = false;
            });

            context.showSnack("Unable to change your password. Please try again.", isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.lowerchangePassword,
          style: AppTypography.heading3(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.lowersecurity,
                  style: AppTypography.body2(context.colors.text2),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: context.colors.surface2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      AuthTextField(
                        label: AppStrings.lowercurrentPassword,
                        hintText: AppStrings.lowercurrentPassword,
                        controller: currentPasswordController,
                        validator: Validators.required,
                        obscureText: obscureCurrent,
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureCurrent
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureCurrent = !obscureCurrent;
                            });
                          },
                        ),
                      ),

                      const SizedBox(height: 20),

                      AuthTextField(
                        label: AppStrings.newPassword,
                        hintText: AppStrings.enterNewPassword,
                        controller: newPasswordController,
                        validator: Validators.required,
                        obscureText: obscureNew,
                        onChanged: _checkPasswordStrength,
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureNew
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureNew = !obscureNew;
                            });
                          },
                        ),
                        onFieldSubmitted: (_) {},
                      ),

                      const SizedBox(height: 20),

                      AuthTextField(
                        label: AppStrings.confirmNewPassword,
                        hintText: AppStrings.lowerconfirmPasswordHint,
                        controller: confirmPasswordController,
                        validator: Validators.required,
                        obscureText: obscureConfirm,
                        prefixIcon: Icons.lock_outline,
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureConfirm
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                          ),
                          onPressed: () {
                            setState(() {
                              obscureConfirm = !obscureConfirm;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppStrings.passwordStrength,
                      style: AppTypography.body1(context.colors.text1),
                    ),
                    Text(
                      strength,
                      style: AppTypography.body2(strengthColor(context)),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                LinearProgressIndicator(
                  value: strengthValue,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(12),
                  backgroundColor: context.colors.surface2,
                  valueColor: AlwaysStoppedAnimation(strengthColor(context)),
                ),

                const SizedBox(height: 24),

                Text(
                  AppStrings.requirements,
                  style: AppTypography.body2(context.colors.text2),
                ),

                const SizedBox(height: 12),

                Container(
                  decoration: BoxDecoration(
                    color: context.colors.surface2,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _requirementItem(
                        hasMinLength,
                        AppStrings.requirementLength,
                      ),
                      _requirementItem(
                        hasUppercase,
                        AppStrings.requirementUppercase,
                      ),
                      _requirementItem(hasNumber, AppStrings.requirementNumber),
                      _requirementItem(
                        hasSpecialChar,
                        AppStrings.requirementSpecial,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: AppButton(
                    text: _loading ? "Updating..." : AppStrings.updatePassword,
                    onPressed: _loading ? null : _updatePassword,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _requirementItem(bool passed, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(
            passed ? Icons.check_circle_outline : Icons.radio_button_unchecked,
            size: 18,
            color: passed ? context.colors.accent : context.colors.text2,
          ),
          const SizedBox(width: 12),
          Text(text, style: AppTypography.body2(context.colors.text2)),
        ],
      ),
    );
  }
}
