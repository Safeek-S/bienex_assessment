import 'package:flutter/material.dart';
import '../../../../domain/entities/product_entity.dart';

class DescriptionSection extends StatelessWidget {
  final ProductEntity product;
  const DescriptionSection({super.key,required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)), 
        const SizedBox(height: 8),
        Text(product.description, style: theme.textTheme.bodyLarge),
      ],
    );
  }
}