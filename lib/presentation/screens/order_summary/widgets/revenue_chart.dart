// lib/screens/order_summary/widgets/revenue_chart.dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/order_cubit.dart';

class RevenueChart extends StatelessWidget {
  const RevenueChart({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final orders = context.watch<OrderCubit>().state.orders;

    final ordersByDate = <String, int>{};
    for (final order in orders) {
      final date = DateFormat('MMM dd').format(order.orderDate);
      ordersByDate[date] = (ordersByDate[date] ?? 0) + 1;
    }

    if (ordersByDate.isEmpty) {
      return const _NoDataCard();
    }

    final sorted = ordersByDate.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    final maxY = (sorted.map((e) => e.value).reduce((a, b) => a > b ? a : b) + 2).toDouble();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 16,
      children: [
        Text(
          'Orders Over Time',
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        
        Card(
          elevation: 6,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              height: 240,
              child: BarChart(_buildChartData(sorted, maxY, theme)),
            ),
          ),
        ),
      ],
    );
  }

  BarChartData _buildChartData(
    List<MapEntry<String, int>> data,
    double maxY,
    ThemeData theme,
  ) {
    return BarChartData(
      alignment: BarChartAlignment.spaceAround,
      maxY: maxY,
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 1,
        getDrawingHorizontalLine: (_) => FlLine(
          color: theme.colorScheme.outline.withValues(alpha: 0.2),
          strokeWidth: 1,
        ),
      ),
      borderData: FlBorderData(show: false),
      titlesData: FlTitlesData(
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 32,
            getTitlesWidget: (value, _) => Text(
              value.toInt().toString(),
              style: TextStyle(fontSize: 11, color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (value, _) {
              final index = value.toInt();
              if (index >= data.length) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  data[index].key,
                  style: TextStyle(fontSize: 10, color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                ),
              );
            },
          ),
        ),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      barTouchData: BarTouchData(
        enabled: true,
        touchTooltipData: BarTouchTooltipData(
          tooltipBgColor: theme.colorScheme.primary,
          tooltipRoundedRadius: 8,
          getTooltipItem: (group, _, rod, rodIndex) => BarTooltipItem(
            '${data[group.x.toInt()].key}\n${rod.toY.toInt()} orders',
            TextStyle(color: theme.colorScheme.onPrimary, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      barGroups: data.asMap().entries.map((e) {
        return BarChartGroupData(
          x: e.key,
          barRods: [
            BarChartRodData(
              toY: e.value.value.toDouble(),
              color: theme.colorScheme.primary,
              width: 20,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
              backDrawRodData: BackgroundBarChartRodData(
                show: true,
                toY: maxY,
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

class _NoDataCard extends StatelessWidget {
  const _NoDataCard();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(32),
        child: Center(child: Text('No order data available')),
      ),
    );
  }
}