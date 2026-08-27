import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/confirm_password.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/icon_badge.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/what_happes_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DeleteAccount extends ConsumerStatefulWidget {
  const DeleteAccount({super.key});

  @override
  ConsumerState<DeleteAccount> createState() => _DeleteAccountState();
}

class _DeleteAccountState extends ConsumerState<DeleteAccount> {
  final TextEditingController deletePasswordController =
      TextEditingController();
  final TextEditingController deleteController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    deletePasswordController.dispose();
    deleteController.dispose();
    super.dispose();
  }

  Future<void> _deleteAccount() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .deleteAccount(
          password: deletePasswordController.text.trim(),
          onSuccess: () {
            if (!mounted) return;
            context.showSnack("Account deleted successfully");
          },
          onFailure: (message) {
            if (!mounted) return;

            context.showSnack("Unable to delete your account. Please try again.", isError: true);
          },
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.deleteAccount,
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
                    color: AppColors.errorBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      IconBadge(
                        icon: Icons.delete_outline,
                        iconColor: AppColors.error,
                        backgroundColor: AppColors.errorBg,
                        size: 56,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.delectAccountTextTitle,
                        style: AppTypography.heading2(AppColors.error),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.delectAccountTextSubTitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: context.colors.text1,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  AppStrings.dataThatWillBeDeleted,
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
                        icon: Icons.close,
                        iconColor: AppColors.error,
                        bgColor: AppColors.errorBg,
                        title: AppStrings.deleteWhathappensTitle1,
                        subTitle: AppStrings.deleteWhathappensSubTitle1,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.close,
                        iconColor: AppColors.error,
                        bgColor: AppColors.errorBg,
                        title: AppStrings.deleteWhathappensTitle2,
                        subTitle: AppStrings.deleteWhathappensSubTitle2,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.close,
                        iconColor: AppColors.error,
                        bgColor: AppColors.errorBg,
                        title: AppStrings.deleteWhathappensTitle3,
                        subTitle: AppStrings.deleteWhathappensSubTitle3,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.close,
                        iconColor: AppColors.error,
                        bgColor: AppColors.errorBg,
                        title: AppStrings.deleteWhathappensTitle4,
                        subTitle: AppStrings.deleteWhathappensSubTitle4,
                      ),
                      const SizedBox(height: 14),
                      WhatHappensCard(
                        icon: Icons.close,
                        iconColor: AppColors.error,
                        bgColor: AppColors.errorBg,
                        title: AppStrings.deleteWhathappensTitle5,
                        subTitle: AppStrings.deleteWhathappensSubTitle5,
                      ),
                      const SizedBox(height: 18),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.errorBg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.warning_amber_rounded,
                              color: AppColors.error,
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                AppStrings.deleteAccountWarning,
                                style: AppTypography.body2(
                                  context.colors.text1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Form(
                        key: _formKey,
                        child: ConfirmPassword(
                          passwordController: deletePasswordController,
                          isTrue: true,
                          deleteController: deleteController,
                          text: AppStrings.confirmDeletion,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Consumer(
                        builder: (context, ref, _) {
                          final loading = ref.watch(authControllerProvider);

                          return SizedBox(
                            width: double.infinity,
                            child: AppButton(
                              isLoading: loading,
                              onPressed: loading ? null : _deleteAccount,
                              text: AppStrings.deleteAccount,
                              color: AppColors.error,
                              textColor: context.colors.text1,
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
