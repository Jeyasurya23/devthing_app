import 'package:devthing/common/constants/typography.dart';
import 'package:devthing/common/theme/theme.dart';
import 'package:devthing/features/screens/views/dashboard/controller/tech_stack_controller.dart';
import 'package:devthing/features/screens/views/dashboard/models/tech_stack_model.dart';
import 'package:devthing/features/screens/views/dashboard/widgets/tech_stack_legend_item.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TechStackDonutChart extends ConsumerStatefulWidget {
  const TechStackDonutChart({super.key});

  @override
  ConsumerState<TechStackDonutChart> createState() => _TechStackDonutChartState();
}

class _TechStackDonutChartState extends ConsumerState<TechStackDonutChart> {
  int touched = 0;

  final colors = <Color>[
    Colors.blue,
    Colors.green,
    Colors.cyan,
    Colors.indigo,
    Colors.orange,
    Colors.red,
    Colors.purple,
    Colors.teal,
    Colors.amber,
    Colors.pink,
    Colors.deepPurple,
    Colors.deepOrange,
    Colors.lightBlue,
    Colors.lightGreen,
    Colors.lime,
    Colors.brown,
    Colors.blueGrey,
    Colors.cyanAccent,
    Colors.greenAccent,
    Colors.amberAccent,
    Colors.orangeAccent,
    Colors.purpleAccent,
    Colors.redAccent,
    Colors.tealAccent,
    Colors.yellow,
    Colors.grey,
    Colors.indigoAccent,
    Colors.deepPurpleAccent,
    Colors.lightBlueAccent,
    Colors.lightGreenAccent,
  ];

  @override
  Widget build(BuildContext context) {
    final techStacksAsync = ref.watch(techStackControllerProvider);

    return techStacksAsync.when(
      data: (techStacks) {
        if (techStacks.isEmpty) {
          return _EmptyState(context: context);
        }
        return _buildChart(context, techStacks);
      },
      loading: () => const SizedBox(
        height: 260,
        child: Center(child: CircularProgressIndicator()),
      ),
      error: (_, _) => SizedBox(
        height: 260,
        child: Center(
          child: Text(
            'Couldn\'t load tech stacks',
            style: AppTypography.body2(context.colors.text2),
          ),
        ),
      ),
    );
  }

  Widget _buildChart(BuildContext context, List<TechStackModel> techStacks) {
    final total = techStacks.fold<int>(
      0,
      (sum, item) => sum + item.contributions,
    );

    final selectedIndex = touched >= 0 && touched < techStacks.length
        ? touched
        : 0;

    final selectedStack = techStacks[selectedIndex];

    return Column(
      children: [
        SizedBox(
          height: 260,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  centerSpaceRadius: 68,
                  sectionsSpace: 4,
                  startDegreeOffset: -90,

                  pieTouchData: PieTouchData(
                    touchCallback: (event, response) {
                      final section = response?.touchedSection;
                      if (section == null) return;

                      final index = section.touchedSectionIndex;
                      if (index < 0) return;

                      if (touched != index) {
                        setState(() {
                          touched = index;
                        });
                      }
                    },
                  ),

                  sections: List.generate(techStacks.length, (index) {
                    final stack = techStacks[index];
                    final selected = selectedIndex == index;

                    return PieChartSectionData(
                      value: stack.contributions.toDouble(),
                      color: colors[index % colors.length],
                      title: '',
                      radius: selected ? 74 : 62,
                    );
                  }),
                ),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeInOut,
              ),

              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Top', style: AppTypography.body3(context.colors.text2)),

                  const SizedBox(height: 4),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Text(
                      selectedStack.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.heading3(context.colors.text1),
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    '${selectedStack.contributions}',
                    style: AppTypography.heading1(context.colors.accent),
                  ),

                  Text(
                    total == 0
                        ? '0%'
                        : '${((selectedStack.contributions / total) * 100).toStringAsFixed(0)}%',
                    style: AppTypography.body3(context.colors.text2),
                  ),
                ],
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: List.generate(techStacks.length, (index) {
            return SizedBox(
              width: MediaQuery.of(context).size.width / 2 - 34,
              child: TechStackLegendItem(
                color: colors[index % colors.length],
                title: techStacks[index].name,
                count: techStacks[index].contributions,
                selected: selectedIndex == index,
                onTap: () {
                  setState(() {
                    touched = index;
                  });
                },
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.context});

  final BuildContext context;

  @override
  Widget build(BuildContext _) {
    return SizedBox(
      height: 260,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.donut_large_outlined, size: 40, color: context.colors.text3),
            const SizedBox(height: 12),
            Text(
              'No tech stack data yet',
              style: AppTypography.body2(context.colors.text2),
            ),
            const SizedBox(height: 4),
            Text(
              'Ask or answer a tagged question to see your top stacks.',
              textAlign: TextAlign.center,
              style: AppTypography.body3(context.colors.text3),
            ),
          ],
        ),
      ),
    );
  }
}