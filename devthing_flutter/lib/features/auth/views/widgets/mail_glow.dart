import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class MailGlowIcon extends StatelessWidget {
  const MailGlowIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: context.isDark
                  ? RadialGradient(
                      colors: [
                        Color(0x666EE7B7),
                        Color(0x336EE7B7),
                        Color(0x116EE7B7),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4, 0.7, 1.0],
                    )
                  : RadialGradient(
                      colors: [
                        Color(0x664F46E5), // 40% opacity
                        Color(0x334F46E5), // 20% opacity
                        Color(0x114F46E5), // 7% opacity
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4, 0.7, 1.0],
                    ),
            ),
          ),
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.accentDim,
              border: Border.all(color: const Color(0x3348F5C2)),
            ),
          ),
          Icon(
            Icons.mail_outline_rounded,
            size: 42,
            color: context.colors.accent,
          ),
        ],
      ),
    );
  }
}
