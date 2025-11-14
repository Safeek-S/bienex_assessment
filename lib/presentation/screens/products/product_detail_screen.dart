import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../domain/entities/product_entity.dart';

import 'widgets/price_tag.dart';
import 'widgets/add_to_cart_button.dart';
import 'widgets/category_chip.dart';
import 'widgets/description_section.dart';
import 'widgets/product_header.dart';
import 'widgets/product_image.dart';
import 'widgets/quantity_selector.dart';
import 'widgets/stock_indicator.dart';

@RoutePage()
class ProductDetailScreen extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  late int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductImage(
                imageUrl: widget.product.image, heroTag: widget.product.id),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProductHeader(product: widget.product),
                  const SizedBox(height: 16),
                  StockIndicator(productId: widget.product.id),
                  const SizedBox(height: 16),
                  PriceTag(price: widget.product.price),
                  const SizedBox(height: 24),
                  DescriptionSection(product: widget.product),
                  const SizedBox(height: 24),
                  CategoryChip(category: widget.product.category),
                  const SizedBox(height: 24),
                  QuantitySelector(
                    initialQuantity: 1,
                    productId: widget.product.id,
                    onChanged: (value) => setState(() => _quantity = value),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AddToCartButton(
        product: widget.product,
        quantity: _quantity,
      ),
    );
  }
}
