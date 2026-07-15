import 'package:emoria_anki_like/features/dashboard/presentation/widgets/metric_tile.dart';
import 'package:flutter/material.dart';

class TodaySummary extends StatelessWidget {
  const TodaySummary({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(
          child: MetricTile(
            label: 'Streak',
            value: '12',
            suffix: 'days',
            icon: Icons.local_fire_department_rounded,
            color: Color(0xFFD78989), // salmon — primary brand
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: MetricTile(
            label: 'Mastered',
            value: '84%',
            suffix: '',
            icon: Icons.check_circle_outline_rounded,
            color: Color(0xFFE9C6DD), // soft pink — secondary brand
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: MetricTile(
            label: 'Reviewed',
            value: '41',
            suffix: 'today',
            icon: Icons.replay_rounded,
            color: Color(0xFFB8A9D9), // soft lavender — accent
          ),
        ),
      ],
    );
  }
}
