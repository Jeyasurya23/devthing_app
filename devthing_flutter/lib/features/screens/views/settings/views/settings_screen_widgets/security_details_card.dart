import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/account_details_row.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/settings_divider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SecurityDetailsCard extends StatelessWidget {
  const SecurityDetailsCard({super.key});

  @override
  Widget build(BuildContext context) {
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
            AppStrings.security,
            style: AppTypography.body1(context.colors.text2),
          ),
          const SizedBox(height: 20),
          AccountdetailsRow(
            icon: Icons.block,
            iconColor: context.isDark ? AppColors.warningDark : AppColors.warning,
            backgroundColor: context.isDark ? AppColors.warningBgDark : AppColors.warningBg,
            title: AppStrings.deactivateAccount,
            sub: AppStrings.deactivateAccountSub,
            color: AppColors.warning,
            submit: () {  
              context.pushNamed(AppRouteConstants.deactivateAccount);
            }
          ),
          const SettingsDivider(),
          AccountdetailsRow(
            icon: Icons.delete_outline,
            iconColor: AppColors.error,
            backgroundColor: AppColors.errorBg,
            title: AppStrings.deleteAccount,
            sub: AppStrings.deleteAccountSub,
            submit: () {  
              context.pushNamed(AppRouteConstants.deleteAccount);
            }
          ),
        ],
      ),
    );
  }
}