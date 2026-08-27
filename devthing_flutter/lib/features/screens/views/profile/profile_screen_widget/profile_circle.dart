import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/utils/extensions.dart';
import 'package:devthing/features/auth/model/user_model.dart';
import 'package:flutter/material.dart';

class ProfileCircle extends StatelessWidget {
  final double radius;
  const ProfileCircle({
    super.key,
    required this.currentUser, required this.radius,
  });

  final User currentUser;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor:
          currentUser.fullName
              .avatarBgColor,
      child: Text(
        currentUser.fullName.initials,
        style: AppTypography.heading3(
          currentUser.fullName.avatarTextColor,
        ),
      ),
    );
  }
}