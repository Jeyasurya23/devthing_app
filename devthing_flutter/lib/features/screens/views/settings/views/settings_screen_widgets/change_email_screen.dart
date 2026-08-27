import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ChangeEmailScreen extends ConsumerStatefulWidget {
  const ChangeEmailScreen({super.key});

  @override
  ConsumerState<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends ConsumerState<ChangeEmailScreen> {
  final _formKey = GlobalKey<FormState>();

  final newEmailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _changeEmailLoading = false;
  bool _verifyLoading = false;
  bool _resendLoading = false;

  bool obscurePassword = true;

  bool get _isBusy => _changeEmailLoading || _verifyLoading || _resendLoading;

  @override
  void dispose() {
    newEmailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    final currentEmail = user?.email ?? "";

    final verified = user?.verified ?? false;

    final pendingEmail = user?.pendingEmail;

    final hasPendingEmail = pendingEmail?.trim().isNotEmpty ?? false;

    Widget content;

    if (hasPendingEmail) {
      content = _buildPendingEmail(pendingEmail!);
    } else if (!verified) {
      content = _buildVerifyCurrentEmail(currentEmail);
    } else {
      content = _buildChangeEmailForm(currentEmail);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.changeEmail,
          style: AppTypography.heading3(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _currentEmailCard(context, currentEmail, verified),

              const SizedBox(height: 24),

              content,
            ],
          ),
        ),
      ),
    );
  }

  Widget _currentEmailCard(BuildContext context, String email, bool verified) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface2,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.email_outlined, color: context.colors.accent),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.currentEmail,
                  style: AppTypography.body3(context.colors.text3),
                ),

                const SizedBox(height: 4),

                Text(email, style: AppTypography.body1(context.colors.text1)),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: verified
                  ? context.colors.accentDim
                  : Colors.orange.withValues(alpha: .12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  verified ? Icons.verified : Icons.warning_amber_rounded,
                  size: 14,
                  color: verified ? context.colors.accent : Colors.orange,
                ),

                const SizedBox(width: 4),

                Text(
                  verified ? AppStrings.verified : AppStrings.notVerified,
                  style: AppTypography.body3(
                    verified ? context.colors.accent : Colors.orange,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifyCurrentEmail(String currentEmail) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: .10),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.warning_amber_rounded, color: Colors.orange),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  "Your email address isn't verified yet. Verify it before changing your email address.",
                  style: AppTypography.body2(context.colors.text2),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          child: AppButton(
            text: _verifyLoading ? "Opening..." : "Verify Email",
            onPressed: _isBusy ? null : () => _verifyCurrent(currentEmail),
          ),
        ),

        const SizedBox(height: 12),

        TextButton(
          onPressed: _isBusy ? null : () => _resend(currentEmail),
          child: _resendLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(AppStrings.resendVerificationEmail),
        ),
      ],
    );
  }

  Widget _buildChangeEmailForm(String currentEmail) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AuthTextField(
            controller: newEmailController,
            label: AppStrings.newEmail,
            hintText: AppStrings.newEmailHint,
            keyboardType: TextInputType.emailAddress,
            validator: (value) {
              final error = Validators.email(value);

              if (error != null) {
                return error;
              }

              if (value!.trim() == currentEmail) {
                return "New email must be different.";
              }

              return null;
            },
            prefixIcon: Icons.email_outlined,
          ),

          const SizedBox(height: 20),

          AuthTextField(
            controller: passwordController,
            label: AppStrings.confirmWithPassword,
            hintText: AppStrings.currentPassword,
            validator: Validators.required,
            obscureText: obscurePassword,
            prefixIcon: Icons.lock_outline,
            suffixIcon: IconButton(
              onPressed: _isBusy
                  ? null
                  : () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
              icon: Icon(
                obscurePassword ? Icons.visibility_off : Icons.visibility,
              ),
            ),
          ),

          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            child: AppButton(
              text: _changeEmailLoading
                  ? "Sending..."
                  : AppStrings.sendVerificationLink,
              onPressed: _isBusy ? null : _changeEmail,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPendingEmail(String pendingEmail) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.colors.surface2,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.mark_email_unread_outlined,
                    color: context.colors.accent,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Pending Email",
                    style: AppTypography.heading3(context.colors.text1),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Text(
                pendingEmail,
                style: AppTypography.body1(context.colors.text1),
              ),

              const SizedBox(height: 16),

              Text(
                "We've sent a verification code to this email address.\n\nYour current email will remain unchanged until verification succeeds.",
                style: AppTypography.body2(context.colors.text2),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        SizedBox(
          width: double.infinity,
          child: AppButton(
            text: _verifyLoading ? "Opening..." : "Verify New Email",
            onPressed: _isBusy
                ? null
                : () => _verifyCurrent(
                    pendingEmail,
                    flow: VerificationFlow.changeEmail,
                  ),
          ),
        ),

        const SizedBox(height: 12),

        TextButton(
          onPressed: _isBusy ? null : () => _resend(pendingEmail),
          child: _resendLoading
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(AppStrings.resendVerificationEmail),
        ),
      ],
    );
  }

  Future<void> _verifyCurrent(
    String email, {
    VerificationFlow flow = VerificationFlow.login,
  }) async {
    if (_isBusy) return;

    setState(() {
      _verifyLoading = true;
    });

    try {
      context.pushNamed(
        AppRouteConstants.verificationRoute,
        extra: VerificationArgs(email: email, flow: flow),
      );
    } catch (e) {
      debugPrint("Navigation Error : $e");
    } finally {
      setState(() {
        _verifyLoading = false;
      });
    }
  }

  Future<void> _resend(String email) async {
    if (_isBusy) return;

    setState(() {
      _resendLoading = true;
    });

    await ref
        .read(authControllerProvider.notifier)
        .resendVerificationEmail(
          email: email,
          onSuccess: () {

            if (!mounted) return;

            setState(() {
              _resendLoading = false;
            });

            context.showSnack(AppStrings.resendOtpSuccess);
          },
          onFailure: (message) {

            if (!mounted) return;

            setState(() {
              _resendLoading = false;
            });

            context.showSnack("Unable to resend the verification email. Please try again.", isError: true);
          },
        );
  }

  Future<void> _changeEmail() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      _changeEmailLoading = true;
    });

    await ref
        .read(authControllerProvider.notifier)
        .changeEmail(
          newEmail: newEmailController.text.trim(),
          password: passwordController.text.trim(),
          onSuccess: () {

            final pendingEmail = ref.read(currentUserProvider)?.pendingEmail;

            if (!mounted) return;

            setState(() {
              _changeEmailLoading = false;
            });

            newEmailController.clear();
            passwordController.clear();

            if (pendingEmail == null || pendingEmail.isEmpty) {
              context.showSnack("Pending email not found.", isError: true);
              return;
            }

            context.pushNamed(
              AppRouteConstants.verificationRoute,
              extra: VerificationArgs(
                email: pendingEmail,
                flow: VerificationFlow.changeEmail,
              ),
            );
          },
          onFailure: (message) {

            if (!mounted) return;

            setState(() {
              _changeEmailLoading = false;
            });

            context.showSnack("Unable to change your email. Please try again.", isError: true);
          },
        );
  }
}
