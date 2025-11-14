// lib/screens/order_summary/widgets/empty_state.dart
import 'package:flutter/material.dart';

class EmptySummary extends StatelessWidget {
  const EmptySummary({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 100,
            color: theme.colorScheme.outline,
          ),
          const SizedBox(height:  24),
          Text(
            'No orders yet',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height:8),
          Text(
            'When you place orders, they\'ll appear here.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}