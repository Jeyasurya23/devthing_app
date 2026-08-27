import 'dart:math' as math;
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class HexagonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = math.min(size.width, size.height) / 2;

    for (int i = 0; i < 6; i++) {
      final angle = (math.pi / 180) * (60 * i);
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    return path;
  }

  @override
  bool shouldReclip(HexagonClipper oldClipper) => false;
}

class HexagonBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  HexagonBorderPainter({required this.color, this.strokeWidth = 2.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeJoin = StrokeJoin.round;

    final path = Path();
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = math.min(size.width, size.height) / 2 - strokeWidth / 2;

    for (int i = 0; i < 6; i++) {
      final angle = (math.pi / 180) * (60 * i);
      final x = cx + r * math.cos(angle);
      final y = cy + r * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(HexagonBorderPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.strokeWidth != strokeWidth;
}

enum HexagonBadgeVariant { unlocked, locked, empty }

class HexagonBadge extends StatelessWidget {
  final HexagonBadgeVariant variant;
  final IconData? icon;
  final Color? badgeColor;
  final double size;
  final VoidCallback? onTap;

  const HexagonBadge({
    super.key,
    required this.variant,
    this.icon,
    this.badgeColor,
    this.size = 56,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size * 1.1,
        child: CustomPaint(
          painter: HexagonBorderPainter(
            color: _borderColor(context),
            strokeWidth: variant == HexagonBadgeVariant.unlocked ? 2.5 : 1.5,
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: ClipPath(
              clipper: HexagonClipper(),
              child: _buildFill(context),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFill(BuildContext context) {
    switch (variant) {
      case HexagonBadgeVariant.unlocked:
        return Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(-0.3, -0.4),
              radius: 0.9,
              colors: [
                (badgeColor ?? context.colors.accent).withValues(alpha: 0.95),
                (badgeColor ?? context.colors.accent).withValues(alpha: 0.7),
                (badgeColor ?? context.colors.accent).withValues(alpha: 0.55),
              ],
            ),
          ),
          child: Center(
            child: Icon(
              icon ?? Icons.emoji_events_rounded,
              color: Colors.white,
              size: size * 0.44,
            ),
          ),
        );

      case HexagonBadgeVariant.locked:
        return Container(
          color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.6),
          child: Center(
            child: Icon(
              Icons.lock_outline_rounded,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.28),
              size: size * 0.38,
            ),
          ),
        );

      case HexagonBadgeVariant.empty:
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest.withValues(alpha: 0.35),
          ),
          child: Center(
            child: Icon(
              Icons.add_rounded,
              color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.5),
              size: size * 0.42,
            ),
          ),
        );
    }
  }

  Color _borderColor(BuildContext context) {
    switch (variant) {
      case HexagonBadgeVariant.unlocked:
        return (badgeColor ?? context.colors.accent).withValues(alpha: 0.8);
      case HexagonBadgeVariant.locked:
        return Theme.of(context).colorScheme.outline.withValues(alpha: 0.25);
      case HexagonBadgeVariant.empty:
        return Theme.of(context).colorScheme.outline.withValues(alpha: 0.25);
    }
  }
}
