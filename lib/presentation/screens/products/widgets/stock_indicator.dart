import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/product_cubit.dart';


class StockIndicator extends StatelessWidget {
  final int productId;

  const StockIndicator({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      buildWhen: (p, c) => p.stockMap != c.stockMap,
      builder: (context, state) {
        final stock = state.stockMap[productId] ?? 0;
        final inStock = stock > 0;
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: inStock ? Colors.green.withValues(alpha:0.1) : Colors.red.withValues(alpha:0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(inStock ? Icons.check_circle : Icons.remove_circle,
                  color: inStock ? Colors.green : Colors.red),
              const SizedBox(width: 8),
              Text(
                inStock ? 'In Stock: $stock units available' : 'Out of Stock',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: inStock ? Colors.green : Colors.red,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}