// lib/screens/order_summary/widgets/summary_card.dart
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/order_cubit.dart';


class SummaryCards extends StatelessWidget {
  const SummaryCards({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final state = context.watch<OrderCubit>().state;

    return IntrinsicHeight(
      child: Row(
        spacing: 16,
        children: [
          Expanded(
            child: SummaryCard(
              icon: Icons.shopping_bag_outlined,
              label: 'Total Orders',
              value: '${state.totalOrders}',
              color: theme.colorScheme.primary,
            ),
          ),

          Expanded(
            child: SummaryCard(
              icon: Icons.trending_up,
              label: 'Total Spent',
              value: '\$${state.totalRevenue.toStringAsFixed(2)}',
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const SummaryCard({super.key, 
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final gradient = LinearGradient(
      colors: [
        color.withValues(alpha: 0.1),
        color.withValues(alpha: 0.05),
      ],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: gradient,
        ),
        child: Column(
          children: [
            Icon(icon, size: 36, color: color),
            const SizedBox(height:12),
            Text(
              value,
            textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height:  4),
            Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}