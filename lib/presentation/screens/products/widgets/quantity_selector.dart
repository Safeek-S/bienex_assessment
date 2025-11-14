// lib/screens/product_detail/widgets/quantity_selector.dart

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/product_cubit.dart';


class QuantitySelector extends StatefulWidget {
  final int initialQuantity;
  final ValueChanged<int> onChanged;
  final int productId;

  const QuantitySelector({
    super.key,
    required this.initialQuantity,
    required this.onChanged,
    required this.productId,
  });

  @override
  State<QuantitySelector> createState() => _QuantitySelectorState();
}

class _QuantitySelectorState extends State<QuantitySelector> {
  late int _quantity;

  @override
  void initState() {
    super.initState();
    _quantity = widget.initialQuantity;
  }

  void _increment() {
    final stock = context.read<ProductCubit>().state.stockMap[widget.productId] ?? 0;
    if (_quantity < stock) {
      setState(() => _quantity++);
      widget.onChanged(_quantity);
    } else {
      _showSnackBar('Only $stock items available in stock', Colors.red);
    }
  }

  void _decrement() {
    if (_quantity > 1) {
      setState(() => _quantity--);
      widget.onChanged(_quantity);
    }
  }

  void _showSnackBar(String message, Color bgColor) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: bgColor),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          'Quantity:',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 16),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.remove),
                onPressed: _quantity > 1 ? _decrement : null,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  '$_quantity',
                  style: theme.textTheme.titleMedium,
                ),
              ),
              BlocBuilder<ProductCubit, ProductState>(
                buildWhen: (p, c) => p.stockMap != c.stockMap,
                builder: (context, state) {
                  final stock = state.stockMap[widget.productId] ?? 0;
                  final canIncrease = _quantity < stock;

                  return IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: canIncrease ? _increment : null,
                    color: canIncrease ? null : Colors.grey,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}