import 'package:devthing/common/constants/colors.dart';
import 'package:devthing/common/constants/font.dart';
import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:flutter/material.dart';

class DashboardHeader extends StatefulWidget {
  const DashboardHeader({super.key, required this.name});

  final String name;

  @override
  State<DashboardHeader> createState() => _DashboardHeaderState();
}

class _DashboardHeaderState extends State<DashboardHeader> {
  static const List<String> _quotes = [
    "Keep building amazing things.",
    "Build. Learn. Share.",
    "One commit at a time.",
    "Every bug solved is progress.",
    "Code today, improve tomorrow.",
    "Stay curious. Keep coding.",
    "Small commits. Big impact.",
    "Knowledge grows when shared.",
    "Every question is a step forward.",
    "Consistency beats intensity.",
    "Ship ideas, not excuses.",
    "Create. Contribute. Inspire.",
    "Today's code shapes tomorrow's future.",
    "Every expert was once a beginner.",
    "Debug with patience. Build with passion.",
    "Learning never stops.",
    "Your next breakthrough starts today.",
    "Think. Build. Repeat.",
    "Stay hungry. Stay coding.",
    "Great software starts with great ideas.",
    "Progress is better than perfection.",
    "Dream in code.",
    "Build products that matter.",
    "The best developers never stop learning.",
    "Turn coffee into clean code.",
    "Share knowledge. Grow together.",
    "Keep your curiosity alive.",
    "Every line of code tells a story.",
    "Solve problems. Create impact.",
    "Welcome back, let's build something awesome.",
  ];

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return "Good Morning ☀️";
    if (hour >= 12 && hour < 17) return "Good Afternoon 🌤️";
    if (hour >= 17 && hour < 21) return "Good Evening 🌇";
    return "Good Night 🌙";
  }

  String get _quoteOfTheDay {
    final today = DateTime.now();
    final index = (today.year + today.month + today.day) % _quotes.length;
    return _quotes[index];
  }

  String get _subTitle {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'Ready to learn something new today?';
    if (hour >= 12 && hour < 17) return 'Keep the momentum going.';
    if (hour >= 17 && hour < 21) return 'Great work today. Keep building.';
    return 'Still coding? Respect the grind.';
  }

  String get _firstName => widget.name.split(' ').first;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? AppColors.darkAccent : AppColors.lightAccent;
    final accentDim = isDark
        ? AppColors.darkAccentDim
        : AppColors.lightAccentDim;
    final surface = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final border = isDark ? AppColors.darkBorder : AppColors.lightBorder;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: border, width: 1),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: isDark ? 0.06 : 0.08),
              blurRadius: 24,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: 16,
              top: 16,
              child: _DotGrid(color: context.colors.accent),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: accentDim,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _greeting,
                      style: AppTypography.body3(accent).copyWith(
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _firstName,
                    style: AppTypography.heading1(context.colors.text1)
                        .copyWith(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          height: 1.1,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _subTitle,
                    style: AppTypography.body3(context.colors.text2),
                  ),
                  const SizedBox(height: 16),
                  Container(height: 1, color: border),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Row(
                      key: ValueKey(_quoteOfTheDay),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 3,
                          height: 38,
                          decoration: BoxDecoration(
                            color: accent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '// quote of the day',
                                style: AppFonts.mono(
                                  fontSize: 10.0,
                                  color: context.colors.text3,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                _quoteOfTheDay,
                                style: AppTypography.body2(context.colors.text2)
                                    .copyWith(
                                      fontStyle: FontStyle.italic,
                                      height: 1.5,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DotGrid extends StatelessWidget {
  const _DotGrid({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      height: 56,
      child: CustomPaint(painter: _DotGridPainter(color: color)),
    );
  }
}

class _DotGridPainter extends CustomPainter {
  const _DotGridPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    const spacing = 10.0;
    const dotRadius = 1.8;
    final cols = (size.width / spacing).floor();
    final rows = (size.height / spacing).floor();

    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        canvas.drawCircle(
          Offset(c * spacing + dotRadius, r * spacing + dotRadius),
          dotRadius,
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DotGridPainter old) => old.color != color;
}
