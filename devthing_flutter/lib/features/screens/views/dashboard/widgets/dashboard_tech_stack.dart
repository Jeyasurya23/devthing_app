import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/tech_stack_donut_chart.dart';
import 'package:flutter/material.dart';

class DashboardTechStack extends StatelessWidget {
  const DashboardTechStack({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Top Tech Stacks',
            style: AppTypography.heading2(
              context.colors.text1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'See where you contribute the most.',
            style: AppTypography.body2(
              context.colors.text2,
            ),
          ),
          const SizedBox(height: 20),
          TechStackDonutChart(),
        ],
      ),
    );
  }
}