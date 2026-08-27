import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/account_details_row.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/icon_badge.dart';
import 'package:devthing/features/screens/views/settings/views/settings_screen_widgets/settings_divider.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/profile_circle.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AccountDetailsCard extends StatelessWidget {
  const AccountDetailsCard({
    super.key,
    required this.currentUser,
  });

  final User currentUser;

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
            AppStrings.accountDetails,
            style: AppTypography.body1(context.colors.text2),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              ProfileCircle(currentUser: currentUser, radius: 30),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    currentUser.fullName,
                    style: AppTypography.heading3(
                      context.colors.text1,
                    ),
                  ),
                  Text(
                    currentUser.username,
                    style: AppTypography.body1(
                      context.colors.text2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SettingsDivider(),
          AccountdetailsRow(
            icon: Icons.mail_outline,
            iconColor: AppColors.darkAccent,
            backgroundColor: AppColors.darkAccentDim,
            title: AppStrings.email,
            sub: currentUser.email,
            color: context.colors.text2,
            submit: () { 
              context.pushNamed(AppRouteConstants.changeEmail);
            }
          ),
          const SettingsDivider(),
          AccountdetailsRow(
            icon: Icons.lock_outline,
            iconColor: AppColors.tagCareer,
            backgroundColor: AppColors.tagCareerBg,
            title: AppStrings.changePassword,
            sub: AppStrings.changePasswordSub, 
            color: context.colors.text2,
            submit: () { 
              context.pushNamed(AppRouteConstants.changePassword);
            },
          ),
          const SettingsDivider(),
          Row(
            children: [
              IconBadge(
                icon: Icons.calendar_today_outlined,
                iconColor: AppColors.tagJava,
                backgroundColor: AppColors.tagJavaBg,
                size: 48,
                iconSize: 24,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.memberSince,
                    style: AppTypography.body2(
                      context.colors.text2,
                    ),
                  ),
                  Text(
                     currentUser.memberSince.toFormattedDate(showDay: true),
                    style: AppTypography.body1(
                      context.colors.text1,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}