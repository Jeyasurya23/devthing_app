import 'package:devthing/common/constants/strings.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/profile/profile_screen_widget/tabbar_delegate.dart';
import 'package:flutter/material.dart';

class MainTab extends StatelessWidget {
  const MainTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      pinned: true,
      delegate: TabBarDelegate(
        TabBar(
          dividerColor: context.colors.text2,
          splashFactory: NoSplash.splashFactory,
          overlayColor: WidgetStateProperty.resolveWith<Color?>((
            Set<WidgetState> states,
          ) {
            return states.contains(WidgetState.focused)
                ? null
                : Colors.transparent;
          }),
          indicatorPadding: EdgeInsetsGeometry.all(4),
          dividerHeight: 0.5,
          tabs: const [
            Tab(text: AppStrings.questions),
            Tab(text: AppStrings.profileAnswers),
            Tab(text: "Badges",)
          ],
        ),
      ),
    );
  }
}