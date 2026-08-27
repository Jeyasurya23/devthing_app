import 'package:devthing/common/routes/app_route_constants.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/common/utils/app_title.dart';
import 'package:devthing/features/widgets/notification_bell_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TitleBar extends StatelessWidget {
  const TitleBar({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        AppTitle(size: 20),
        const Spacer(),

        IconButton(
          onPressed: () => context.pushNamed(AppRouteConstants.postRoute),
          icon: Icon(Icons.add, color: context.colors.text2, size: 30),
        ),

        const NotificationBellButton(),
      ],
    );
  }
}
