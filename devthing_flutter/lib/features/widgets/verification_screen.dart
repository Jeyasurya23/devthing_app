import 'dart:async';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/auth/model/verification_args.dart';
import 'package:devthing/features/auth/views/widgets/mail_glow.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class VerificationScreen extends ConsumerStatefulWidget {
  const VerificationScreen({super.key, required this.args});

  final VerificationArgs args;

  @override
  ConsumerState<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends ConsumerState<VerificationScreen> {
  static const int _initialSeconds = 300;

  late int _secondsRemaining;

  Timer? _timer;

  bool _hasResent = false;

  bool _verifyLoading = false;

  bool _resendLoading = false;

  final otpController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.args.flow == VerificationFlow.changeEmail ) {
      _secondsRemaining = 0;
    } else {
      _secondsRemaining = _initialSeconds;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      if (widget.args.flow != VerificationFlow.changeEmail) {
        context.showSnack(AppStrings.verificationLinkSent);
      }

      if (widget.args.flow != VerificationFlow.changeEmail) {
        _startTimer();
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining <= 0) {
        timer.cancel();
        return;
      }

      if (!mounted) return;

      setState(() {
        _secondsRemaining--;
      });
    });
  }

  String get timerText {
    final minutes = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');

    final seconds = (_secondsRemaining % 60).toString().padLeft(2, '0');

    return "$minutes:$seconds";
  }

  Future<void> _verifyOtp() async {
    if (otpController.text.trim().length != 6) {
      context.showSnack(AppStrings.invalidOtp, isError: true);
      return;
    }

    setState(() {
      _verifyLoading = true;
    });

    await ref
        .read(authControllerProvider.notifier)
        .verifyEmail(
          email: widget.args.email,
          otp: otpController.text.trim(),
          onSuccess: () async {

            if (!mounted) return;

            setState(() {
              _verifyLoading = false;
            });

            context.showSnack(AppStrings.emailVerified);

            switch (widget.args.flow) {
              case VerificationFlow.signup:
                context.goNamed(AppRouteConstants.loginRoute);
                break;

              case VerificationFlow.login:
                context.goNamed(AppRouteConstants.loginRoute);
                break;

              case VerificationFlow.changeEmail:
                await ref.read(authControllerProvider.notifier).me();

                if (!mounted) return;
                context.goNamed(AppRouteConstants.homeRoute);
                break;
            }
          },
          onFailure: (message) {
            if (!mounted) return;

            setState(() {
              _verifyLoading = false;
            });

            context.showSnack("Verification failed. Please check the code and try again.", isError: true);
          },
        );
  }

  Future<void> _resendOtp() async {
    setState(() {
      _resendLoading = true;
    });

    await ref
        .read(authControllerProvider.notifier)
        .resendVerificationEmail(
          email: widget.args.email,
          onSuccess: () {
            if (!mounted) return;

            setState(() {
              _resendLoading = false;
              _hasResent = true;
              _secondsRemaining = _initialSeconds;
            });

            _startTimer();

            context.showSnack(AppStrings.resendOtpSuccess);
          },
          onFailure: (message) {
            if (!mounted) return;

            setState(() {
              _resendLoading = false;
            });

            context.showSnack("Unable to resend the verification code. Please try again.", isError: true);
          },
        );
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 52,
      height: 60,
      textStyle: AppTypography.heading3(context.colors.text1),
      decoration: BoxDecoration(
        color: context.colors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.colors.border),
      ),
    );

    final canResend = _secondsRemaining == 0;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 30),

              const MailGlowIcon(),

              const SizedBox(height: 32),

              Text(
                AppStrings.checkYourEmail,
                textAlign: TextAlign.center,
                style: AppTypography.heading2(context.colors.text1),
              ),

              const SizedBox(height: 16),

              Text(
                AppStrings.verificationEmailDescription,
                textAlign: TextAlign.center,
                style: AppTypography.body2(context.colors.text2),
              ),

              const SizedBox(height: 28),

              Container(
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
                      child: Text(
                        widget.args.email,
                        style: AppTypography.body1(context.colors.text1),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              Pinput(
                controller: otpController,
                length: 6,
                keyboardType: TextInputType.number,
                defaultPinTheme: defaultPinTheme,
                focusedPinTheme: defaultPinTheme.copyDecorationWith(
                  border: Border.all(color: context.colors.accent, width: 2),
                ),
                onChanged: (_) {
                  setState(() {});
                },
                onCompleted: (_) => _verifyOtp(),
              ),

              const SizedBox(height: 28),
              // Show timer only after first resend for Change Email
              if (widget.args.flow != VerificationFlow.changeEmail ||
                  _hasResent)
                Text(
                  timerText,
                  style: AppTypography.heading2(context.colors.accent),
                ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: AppButton(
                  text: _verifyLoading
                      ? AppStrings.verifying
                      : AppStrings.verifyOtp,
                  onPressed: _verifyLoading || otpController.text.length != 6
                      ? null
                      : _verifyOtp,
                ),
              ),

              const SizedBox(height: 16),

              // Change Email
              if (widget.args.flow == VerificationFlow.changeEmail &&
                  !_hasResent)
                TextButton(
                  onPressed: _resendLoading ? null : _resendOtp,
                  child: _resendLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          AppStrings.resendOtp,
                          style: AppTypography.body2(context.colors.accent),
                        ),
                )
              // Signup / Login
              else
                TextButton(
                  onPressed: (!_resendLoading && canResend) ? _resendOtp : null,
                  child: _resendLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          canResend
                              ? AppStrings.resendOtp
                              : "${AppStrings.resendOtp} ($timerText)",
                          style: AppTypography.body2(
                            canResend
                                ? context.colors.accent
                                : context.colors.text3,
                          ),
                        ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
