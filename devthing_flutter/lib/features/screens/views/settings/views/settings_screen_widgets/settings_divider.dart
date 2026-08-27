import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class SettingsDivider extends StatelessWidget {
  const SettingsDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 24,
      thickness: 1,
      color: context.colors.text2.withValues(alpha: 0.3),
    );
  }
}