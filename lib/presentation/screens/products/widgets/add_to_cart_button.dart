// lib/screens/product_detail/widgets/add_to_cart_button.dart

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/entities/cart_item_entity.dart';
import '../../../../domain/entities/product_entity.dart';
import '../../../../utils/app_enums.dart';
import '../../../routes/app_router.gr.dart';
import '../../cart/cubit/cart_cubit.dart';
import '../cubit/product_cubit.dart';


class AddToCartButton extends StatelessWidget {
  final ProductEntity product;
  final int quantity;

  const AddToCartButton({
    super.key,
    required this.product,
    required this.quantity,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha:0.1), blurRadius: 10, offset: const Offset(0, -2)),
        ],
      ),
      child: BlocConsumer<CartCubit, CartState>(
        listenWhen: (p, c) => p.addToCartStatus != c.addToCartStatus,
        listener: (context, state) {
          if (state.addToCartStatus == ApiStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Added to cart successfully!'), backgroundColor: Colors.green),
            );
            context.read<ProductCubit>().refreshStock();
          } else if (state.addToCartStatus == ApiStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        buildWhen: (p, c) =>
            p.addToCartStatus != c.addToCartStatus || p.cartItems != c.cartItems,
        builder: (context, state) {
          final alreadyInCart = state.cartItems.any((i) => i.productId == product.id);

          return ElevatedButton.icon(
            onPressed: state.isAddingToCart
                ? null
                : () {
                    if (alreadyInCart) {
                      context.router.replace(const CartRoute());
                      return;
                    }

                    // Stock & quantity already validated in QuantitySelector
                    context.read<CartCubit>().addToCart(
                        CartItemEntity(
    productId: product.id,
    title: product.title,
    price: product.price,
    image: product.image,
    quantity: quantity,
  ),
                        );
                  },
            icon: state.isAddingToCart
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(alreadyInCart ? Icons.shopping_cart : Icons.add_shopping_cart),
            label: Text(
              state.isAddingToCart
                  ? 'Adding...'
                  : alreadyInCart
                      ? 'Go to Cart'
                      : 'Add to Cart',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.onPrimary,
              disabledBackgroundColor: Theme.of(context).colorScheme.primary.withValues(alpha:0.5),
              disabledForegroundColor: Theme.of(context).colorScheme.onPrimary.withValues(alpha:0.7),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 4,
            ),
          );
        },
      ),
    );
  }
}