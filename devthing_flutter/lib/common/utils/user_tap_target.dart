import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserTapTarget extends StatelessWidget {
  const UserTapTarget({
    super.key,
    required this.userId,
    required this.child,
  });

  final int userId;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        context.pushNamed(
          AppRouteConstants.userProfile,
          pathParameters: {'userId': '$userId'},
          extra: true,
        );
      },
      child: child,
    );
  }
}