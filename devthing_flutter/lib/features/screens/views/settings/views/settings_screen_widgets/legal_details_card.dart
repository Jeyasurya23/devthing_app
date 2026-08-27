import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/account_details_row.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/settings_divider.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LegalDetailsCard extends StatelessWidget {
  const LegalDetailsCard({
    super.key,
  });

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
            AppStrings.legal,
            style: AppTypography.body1(context.colors.text2),
          ),
          const SizedBox(height: 20),
          AccountdetailsRow(
            icon: Icons.shield_outlined,
            iconColor: AppColors.tagReact,
            backgroundColor: AppColors.tagReactBg,
            title: AppStrings.privacyPolicy,
            sub: AppStrings.privacyPolicySub,
            color: context.colors.text2,
            submit: () {  
              context.pushNamed(AppRouteConstants.privacyPolicy);
            }
          ),
          const SettingsDivider(),
          AccountdetailsRow(
            icon: Icons.file_copy_outlined,
            iconColor: AppColors.tagSpring,
            backgroundColor: AppColors.tagSpringBg,
            title: AppStrings.termsAndCondition,
            sub: AppStrings.termsAndConditionSub,
            color: context.colors.text2,
            submit: () {  
              context.pushNamed(AppRouteConstants.terms);
            }
          ),
        ],
      ),
    );
  }
}