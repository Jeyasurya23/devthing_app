import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/profile_stat.dart';
import 'package:flutter/material.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({
    super.key,
    required this.currentUser,
  });

  final User currentUser;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          currentUser.fullName,
          style: AppTypography.heading3(
            context.colors.text1,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          spacing: 28,
          children: [
            profileStat(
              (currentUser.questions).compact,
              AppStrings.questions,
              context,
            ),
            profileStat(
              (currentUser.answers).compact,
              AppStrings.profileAnswers,
              context,
            ),
            profileStat(
              (currentUser.upvotes).compact,
              AppStrings.upVotes,
              context,
            ),
          ],
        ),
      ],
    );
  }
}