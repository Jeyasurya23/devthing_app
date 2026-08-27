import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/current_user.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_button.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/controller/auth_controller.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/account_details_card.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/legal_details_card.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/preferences_details_card.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/security_details_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {

  Future<void> logout() async {
    context.showSnack(AppStrings.logoutSuccess);

    await Future.delayed(const Duration(milliseconds: 300));
    await ref.read(authControllerProvider.notifier).logout();
  }

    final user = ref.watch(currentUserProvider);

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppStrings.settings,
          style: AppTypography.heading2(context.colors.text1),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              children: [
                AccountDetailsCard(currentUser: user),
                const SizedBox(height: 20,),
                PreferencesDetailsCard(),
                const SizedBox(height: 20,),
                LegalDetailsCard(),
                const SizedBox(height: 20,),
                SecurityDetailsCard(),
                const SizedBox(height: 20,),
                SizedBox(
                  width: double.infinity,
                  child: AppButton(text: AppStrings.logOut, onPressed: logout, color: AppColors.error,),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


