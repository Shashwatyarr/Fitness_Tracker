import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../core/theme.dart';

class StatsGrid extends StatelessWidget {
  final int calories;
  final int minutes;

  const StatsGrid({
    Key? key,
    required this.calories,
    required this.minutes,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double calPercent = calories / 2000;
    if (calPercent > 1.0) calPercent = 1.0;
    
    double minPercent = minutes / 60;
    if (minPercent > 1.0) minPercent = 1.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildStatCard(
            context,
            title: 'Calories',
            value: calories.toString(),
            unit: 'kcal',
            percent: calPercent,
            color: AppTheme.chartColor3,
          ),
          _buildStatCard(
            context,
            title: 'Duration',
            value: minutes.toString(),
            unit: 'min',
            percent: minPercent,
            color: AppTheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required String value,
    required String unit,
    required double percent,
    required Color color,
  }) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardColor.withOpacity(0.8),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          CircularPercentIndicator(
            radius: 40.0,
            lineWidth: 10.0,
            animation: true,
            percent: percent,
            center: Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
            ),
            circularStrokeCap: CircularStrokeCap.round,
            progressColor: color,
            backgroundColor: Colors.white.withOpacity(0.05),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          Text(
            unit,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12),
          ),
        ],
      ),
    );
  }
}
