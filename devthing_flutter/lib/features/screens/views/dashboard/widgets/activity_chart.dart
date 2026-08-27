import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ActivityChart extends StatelessWidget {
  const ActivityChart({
    super.key,
    required this.values,
    required this.labels,
  });

  final List<double> values;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    final maxValue = values.reduce((a, b) => a > b ? a : b);
    final maxY = ((maxValue / 2).ceil() * 2 + 2).toDouble();

    return SizedBox(
      height: 240,
      child: BarChart(
        BarChartData(
          minY: 0,
          maxY: maxY,
          alignment: BarChartAlignment.spaceAround,

          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: 2,
            getDrawingHorizontalLine: (_) => FlLine(
              color: context.colors.border.withValues(alpha: .1),
              strokeWidth: 1,
            ),
          ),

          borderData: FlBorderData(
            show: true,
            border: Border(
              left: BorderSide(
                color: context.colors.border.withValues(alpha: .2),
                width: 1,
              ),
              bottom: BorderSide(
                color: context.colors.border.withValues(alpha: .2),
                width: 1,
              ),
              top: BorderSide.none,
              right: BorderSide.none,
            ),
          ),

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(),
            rightTitles: const AxisTitles(),

            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                interval: 2,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: AppTypography.body3(
                      context.colors.text2,
                    ),
                  );
                },
              ),
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 28,
                getTitlesWidget: (value, meta) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      labels[value.toInt()],
                      style: AppTypography.body3(
                        context.colors.text2,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              getTooltipColor: (_) => context.colors.surface,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                return BarTooltipItem(
                  '${labels[group.x]}\n${rod.toY.toInt()}',
                  AppTypography.body2(
                    context.colors.text1,
                  ),
                );
              },
            ),
          ),

          barGroups: List.generate(
            values.length,
            (index) => BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: values[index],
                  width: 24,
                  borderRadius: BorderRadius.circular(2),
                  color: context.colors.accent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}