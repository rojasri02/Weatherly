
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class TemperatureChart extends StatelessWidget {
  final List<double> temperatures;
  final List<String> labels;

  const TemperatureChart({
    super.key,
    required this.temperatures,
    required this.labels,
  });

  @override
  Widget build(BuildContext context) {
    if (temperatures.isEmpty || labels.length != temperatures.length) {
      return const Center(
        child: Text('No temperature data available'),
      );
    }

    final spots = List.generate(
      temperatures.length,
          (index) => FlSpot(
        index.toDouble(),
        temperatures[index],
      ),
    );

    final minTemp = temperatures.reduce(
          (a, b) => a < b ? a : b,
    );

    final maxTemp = temperatures.reduce(
          (a, b) => a > b ? a : b,
    );

    final difference = maxTemp - minTemp;
    final interval = difference == 0 ? 5.0 : difference / 3;

    return Container(
      height: 230,
      padding: const EdgeInsets.fromLTRB(8, 20, 18, 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: LineChart(
        LineChartData(
          minY: minTemp - 3,
          maxY: maxTemp + 3,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) {
              return FlLine(
                color: AppColors.deepNavy.withValues(alpha: 0.08),
                strokeWidth: 1,
              );
            },
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 38,
                getTitlesWidget: (value, meta) {
                  return Text(
                    '${value.round()}°',
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.mutedText,
                    ),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();

                  if (index < 0 || index >= labels.length) {
                    return const SizedBox.shrink();
                  }

                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      labels[index],
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.mutedText,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: AppColors.deepNavy,
              barWidth: 3,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show: true,
                getDotPainter: (spot, percent, barData, index) {
                  return FlDotCirclePainter(
                    radius: 4,
                    color: AppColors.peach,
                    strokeWidth: 2,
                    strokeColor: AppColors.deepNavy,
                  );
                },
              ),
              belowBarData: BarAreaData(
                show: true,
                color: AppColors.skyBlue.withValues(alpha: 0.25),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
