import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/provider/theme_provider.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/account_details_row.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/notification_prefrence_row.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/settings_divider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PreferencesDetailsCard extends ConsumerWidget {
  const PreferencesDetailsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final themeMode = ref.watch(themeProvider);
   final platformBrightness = MediaQuery.platformBrightnessOf(context);

   final isDark = themeMode == ThemeMode.dark ||
      (themeMode == ThemeMode.system && platformBrightness == Brightness.dark);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(width: 1, color: context.colors.text2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.preferences,
            style: AppTypography.body1(context.colors.text2),
          ),
          const SizedBox(height: 20),
          NotificationPrefrenceRow(
            icon: isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            iconColor: AppColors.tagCareer,
            backgroundColor: AppColors.tagCareerBg,
            title: isDark ? AppStrings.darkMode : AppStrings.lightMode,
            sub: isDark ? AppStrings.darkModeSub : AppStrings.lightModeSub,
            isSwitched: isDark,
            switched: (value) {
              ref
                  .read(themeProvider.notifier)
                  .changeTheme(value ? ThemeMode.dark : ThemeMode.light);
            },
          ),
          // AccountdetailsRow(
          //   icon: Icons.notifications_none_outlined,
          //   iconColor: AppColors.tagCareer,
          //   backgroundColor: AppColors.tagCareerBg,
          //   title: AppStrings.notificationPreferences,
          //   sub: AppStrings.notificationPreferencesSub,
          //   color: context.colors.text2,
          //   submit: () {
          //     context.pushNamed(AppRouteConstants.notificationPreference);
          //   }
          // ),
          const SettingsDivider(),
          AccountdetailsRow(
            icon: Icons.auto_awesome,
            iconColor: AppColors.tagFlutter,
            backgroundColor: AppColors.tagFlutterBg,
            title: AppStrings.devAiDetails,
            sub: AppStrings.devAiDetailsSub,
            color: context.colors.text2,
            submit: () {
              context.pushNamed(AppRouteConstants.aiDetails);
            },
          ),
        ],
      ),
    );
  }
}
