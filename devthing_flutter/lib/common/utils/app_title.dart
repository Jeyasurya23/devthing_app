import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class AppTitle extends StatelessWidget {
  final double size;
  const AppTitle({
    super.key, required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontSize: size,
          fontWeight: FontWeight.w700,
        ),
        children: [
          TextSpan(
            text: '<',
            style: TextStyle(color: context.colors.accent), 
          ),
          TextSpan(
            text: 'Dev',
            style: TextStyle(color: context.colors.text1), 
          ),
          TextSpan(
            text: 'Thing',
            style: TextStyle(
              color: context.colors.accent,
            ),
          ),
          TextSpan(
            text: '/>',
            style: TextStyle(
              color: context.colors.accent,
            ),
          ),
        ],
      ),
    );
  }
}
