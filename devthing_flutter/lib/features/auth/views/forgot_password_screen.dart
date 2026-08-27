import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/common/utils/validators.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/views/widgets/mail_glow.dart';
import 'package:devthing/features/auth/views/widgets/authfields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

enum _ForgotStep { email, resetPassword }

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  _ForgotStep _step = _ForgotStep.email;

  final _emailFormKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  bool _sendingCode = false;

  final _resetFormKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _submitting = false;
  String? _otpError;

  bool hasMinLength = false;
  bool hasUppercase = false;
  bool hasNumber = false;
  bool hasSpecialChar = false;
  String _strength = AppStrings.weak;

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _checkStrength(String value) {
    setState(() {
      hasMinLength = value.length >= 8;
      hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
      hasNumber = RegExp(r'[0-9]').hasMatch(value);
      hasSpecialChar = RegExp(r'[!@#\$%^&*(),.?":{}|<>]').hasMatch(value);

      final score =
          [hasMinLength, hasUppercase, hasNumber, hasSpecialChar]
              .where((e) => e)
              .length;

      if (score <= 1) {
        _strength = AppStrings.weak;
      } else if (score <= 3) {
        _strength = AppStrings.medium;
      } else {
        _strength = AppStrings.strong;
      }
    });
  }

  double get _strengthValue =>
      [hasMinLength, hasUppercase, hasNumber, hasSpecialChar]
          .where((e) => e)
          .length /
      4;

  Color _strengthColor(BuildContext context) {
    switch (_strength) {
      case 'Strong':
        return context.colors.accent;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  Future<void> _sendCode() async {
    if (!_emailFormKey.currentState!.validate()) return;

    setState(() => _sendingCode = true);

    await ref.read(authControllerProvider.notifier).forgotPassword(
          email: _emailController.text.trim(),
          onSuccess: () {
            if (!mounted) return;
            setState(() {
              _sendingCode = false;
              _step = _ForgotStep.resetPassword;
            });
          },
          onFailure: (message) {
            if (!mounted) return;
            setState(() => _sendingCode = false);
            context.showSnack('Failed to send email. Please try again later.', isError: true);
          },
        );
  }

  Future<void> _resetPassword() async {
    final otp = _otpController.text.trim();
    if (otp.length < 6) {
      setState(() => _otpError = 'Enter the 6-digit code');
      return;
    } else {
      setState(() => _otpError = null);
    }

    if (!_resetFormKey.currentState!.validate()) return;

    setState(() => _submitting = true);

    await ref.read(authControllerProvider.notifier).resetPassword(
          email: _emailController.text.trim(),
          otp: otp,
          newPassword: _newPasswordController.text,
          onSuccess: () {
            if (!mounted) return;
            setState(() => _submitting = false);
            context.showSnack('Password changed successfully');
            context.go('/login');
          },
          onFailure: (message) {
            if (!mounted) return;
            setState(() => _submitting = false);
            context.showSnack('Unable to complete your request. Please try again.', isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            if (_step == _ForgotStep.resetPassword) {
              setState(() {
                _step = _ForgotStep.email;
                _otpController.clear();
                _newPasswordController.clear();
                _confirmPasswordController.clear();
                _otpError = null;
                hasMinLength = false;
                hasUppercase = false;
                hasNumber = false;
                hasSpecialChar = false;
                _strength = AppStrings.weak;
              });
            } else {
              context.pop();
            }
          },
        ),
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          transitionBuilder: (child, animation) {
            final offsetAnimation = Tween<Offset>(
              begin: const Offset(1.0, 0.0),
              end: Offset.zero,
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ));
            return SlideTransition(position: offsetAnimation, child: child);
          },
          child: _step == _ForgotStep.email
              ? _emailStep()
              : _resetStep(),
        ),
      ),
    );
  }

  Widget _emailStep() {
    return SingleChildScrollView(
      key: const ValueKey('email'),
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            const Center(child: MailGlowIcon()),
            Center(
              child: Text(
                AppStrings.forgotPassword,
                style: AppTypography.heading1(context.colors.text1),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: Text(
                AppStrings.forgotPasswordSubtitle,
                textAlign: TextAlign.center,
                style: AppTypography.body1(context.colors.text2),
              ),
            ),
            const SizedBox(height: 50),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.emailAddress,
                style: AppTypography.body1(context.colors.text2),
              ),
            ),
            const SizedBox(height: 6),
            Form(
              key: _emailFormKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                children: [
                  TextFormField(
                    controller: _emailController,
                    validator: (v) => Validators.email(v),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.done,
                    autofillHints: const [AutofillHints.email],
                    onFieldSubmitted: (_) => _sendCode(),
                    decoration: InputDecoration(
                      hintText: AppStrings.emailHint,
                      prefixIcon: const Icon(Icons.mail_outline_outlined),
                      prefixIconColor: context.colors.text2,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: AppButton(
                      text: _sendingCode
                          ? 'Sending…'
                          : AppStrings.sendResetLink,
                      onPressed: _sendingCode ? null : _sendCode,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => context.pop(),
              child: Text(AppStrings.backToLogin),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resetStep() {
    final colors = context.colors;

    final defaultPinTheme = PinTheme(
      width: 48,
      height: 54,
      textStyle: AppTypography.heading2(colors.text1),
      decoration: BoxDecoration(
        color: colors.surface2,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.text2.withValues(alpha:0.2), width: 1.5),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: colors.accent, width: 2),
        boxShadow: [
          BoxShadow(
            color: colors.accent.withValues(alpha:0.25),
            blurRadius: 8,
            spreadRadius: 0,
          ),
        ],
      ),
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border:
            Border.all(color: colors.accent.withValues(alpha:0.6), width: 1.5),
      ),
    );

    final errorPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: Colors.redAccent, width: 1.5),
      ),
    );

    return SingleChildScrollView(
      key: const ValueKey('reset'),
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              AppStrings.resetPassword,
              style: AppTypography.heading1(colors.text1),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: Text(
              'Enter the 6-digit code sent to ${_emailController.text.trim()}',
              textAlign: TextAlign.center,
              style: AppTypography.body1(colors.text2),
            ),
          ),
          const SizedBox(height: 32),

          Text(AppStrings.verificationCode,
              style: AppTypography.body1(colors.text2)),
          const SizedBox(height: 12),
          Center(
            child: Pinput(
              length: 6,
              controller: _otpController,
              keyboardType: TextInputType.number,
              defaultPinTheme: defaultPinTheme,
              focusedPinTheme: focusedPinTheme,
              submittedPinTheme: submittedPinTheme,
              errorPinTheme: errorPinTheme,
              onChanged: (_) {
                if (_otpError != null) setState(() => _otpError = null);
              },
              onCompleted: (_) => FocusScope.of(context).nextFocus(),
            ),
          ),
          if (_otpError != null) ...[
            const SizedBox(height: 6),
            Center(
              child: Text(_otpError!,
                  style: AppTypography.body1(Colors.redAccent)),
            ),
          ],

          const SizedBox(height: 28),

          Form(
            key: _resetFormKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                AuthTextField(
                  label: AppStrings.newPassword,
                  hintText: AppStrings.enterNewPassword,
                  controller: _newPasswordController,
                  validator: Validators.password,
                  obscureText: _obscureNew,
                  onChanged: _checkStrength,
                  prefixIcon: Icons.lock_outline,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureNew
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _obscureNew = !_obscureNew),
                  ),
                ),
                const SizedBox(height: 20),
                AuthTextField(
                  label: AppStrings.confirmNewPassword,
                  hintText: AppStrings.lowerconfirmPasswordHint,
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirm,
                  prefixIcon: Icons.lock_outline,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Confirm your password';
                    if (v != _newPasswordController.text) {
                      return AppStrings.passwordsDoNotMatch;
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirm
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                    onPressed: () =>
                        setState(() => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(AppStrings.passwordStrength,
                  style: AppTypography.body1(colors.text1)),
              Text(_strength,
                  style: AppTypography.body2(_strengthColor(context))),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: _strengthValue,
            minHeight: 6,
            borderRadius: BorderRadius.circular(12),
            backgroundColor: colors.surface2,
            valueColor: AlwaysStoppedAnimation(_strengthColor(context)),
          ),

          const SizedBox(height: 24),

          Text(AppStrings.requirements,
              style: AppTypography.body2(colors.text2)),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: colors.surface2,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                _req(hasMinLength, AppStrings.requirementLength),
                _req(hasUppercase, AppStrings.requirementUppercase),
                _req(hasNumber, AppStrings.requirementNumber),
                _req(hasSpecialChar, AppStrings.requirementSpecial),
              ],
            ),
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: AppButton(
              text: _submitting
                  ? 'Changing password…'
                  : AppStrings.updatePassword,
              onPressed: _submitting ? null : _resetPassword,
            ),
          ),

          const SizedBox(height: 12),

          Center(
            child: TextButton(
              onPressed: () => context.go('/login'),
              child: Text(AppStrings.backToLogin),
            ),
          ),
        ],
      ),
    );
  }

  Widget _req(bool passed, String text) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(
            passed
                ? Icons.check_circle_outline
                : Icons.radio_button_unchecked,
            size: 18,
            color: passed ? colors.accent : colors.text2,
          ),
          const SizedBox(width: 12),
          Text(text, style: AppTypography.body2(colors.text2)),
        ],
      ),
    );
  }
}