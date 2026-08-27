import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/confirm_password.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/what_happes_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DeactivateAccount extends ConsumerStatefulWidget {
  const DeactivateAccount({super.key});

  @override
  ConsumerState<DeactivateAccount> createState() => _DeactivateAccountState();
}

class _DeactivateAccountState extends ConsumerState<DeactivateAccount> {
  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  Future<void> deactivateAccount() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .deactivateAccount(
          password: passwordController.text.trim(),
          onSuccess: () {
            if (!mounted) return;
            context.showSnack("Account deactivated successfully");
          },
          onFailure: (message) {
            if (!mounted) return;

            context.showSnack("Unable to deactivate your account. Please try again.", isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.deactivateAccount,
          style: AppTypography.heading2(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  decoration: BoxDecoration(
                    color: context.isDark
                        ? AppColors.warningBgDark
                        : AppColors.warningBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.warning_amber_outlined,
                            color: AppColors.warning,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            AppStrings.deactivateAccountSub,
                            style: AppTypography.heading3(AppColors.warning),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        AppStrings.deactivateAccountSubText,
                        style: AppTypography.body1(context.colors.text1),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  AppStrings.whathappens,
                  style: AppTypography.body1(context.colors.text2),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      WhatHappensCard(
                        icon: Icons.visibility_off_outlined,
                        iconColor: AppColors.tagJava,
                        bgColor: AppColors.tagJavaBg,
                        title: AppStrings.whathappensTitle1,
                        subTitle: AppStrings.whathappensSub1,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.messenger_outline,
                        iconColor: AppColors.tagJava,
                        bgColor: AppColors.tagJavaBg,
                        title: AppStrings.whathappensTitle2,
                        subTitle: AppStrings.whathappensSub2,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.notifications_none_outlined,
                        iconColor: AppColors.tagJava,
                        bgColor: AppColors.tagJavaBg,
                        title: AppStrings.whathappensTitle3,
                        subTitle: AppStrings.whathappensSub3,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.refresh_outlined,
                        iconColor: AppColors.tagFlutter,
                        bgColor: AppColors.tagFlutterBg,
                        title: AppStrings.whathappensTitle4,
                        subTitle: AppStrings.whathappensSub4,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Form(
                  key: _formKey,
                  child: ConfirmPassword(
                    passwordController: passwordController,
                    text: AppStrings.confirmDeactivation,
                  ),
                ),
                const SizedBox(height: 12),
                Consumer(
                  builder: (context, ref, _) {
                    final loading = ref.watch(authControllerProvider);

                    return SizedBox(
                      width: double.infinity,
                      child: AppButton(
                        text: AppStrings.deactivateAccount,
                        isLoading: loading,
                        onPressed: loading ? null : deactivateAccount,
                        color: context.isDark
                            ? AppColors.warningBgDark
                            : AppColors.warningBg,
                        textColor: AppColors.warning,
                      ),
                    );
                  },
                ),
                Center(
                  child: TextButton(
                    onPressed: () {
                      context.pop();
                    },
                    child: Text(
                      AppStrings.cancel,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
