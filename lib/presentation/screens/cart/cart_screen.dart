import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/presentation/screens/cart/cubit/cart_cubit.dart';
import 'package:mobile_ecomm_app/presentation/screens/products/cubit/product_cubit.dart';
import 'package:mobile_ecomm_app/utils/app_enums.dart';

import '../../routes/app_router.gr.dart';
import 'widgets/cart_empty_screen.dart';
import 'widgets/cart_item_card.dart';
import 'widgets/cart_summary.dart';
import 'widgets/place_order_button.dart';

@RoutePage()
class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartCubit>().fetchCartItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shopping Cart')),
      body: BlocConsumer<CartCubit, CartState>(
        listenWhen: (p, c) => p.placeOrderStatus != c.placeOrderStatus,
        listener: (context, state) {
          if (state.placeOrderStatus == ApiStatus.success) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Order placed successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            context.read<ProductCubit>().refreshStock();
            context.router.replaceAll([const HomeRoute()]);
          } else if (state.placeOrderStatus == ApiStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        buildWhen: (p, c) =>
            p.cartItems != c.cartItems || p.fetchCartStatus != c.fetchCartStatus,
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.cartItems.isEmpty) {
            return const CartEmptyScreen();
          }

          return Column(
            spacing: 16,
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.cartItems.length,
                  itemBuilder: (context, index) {
                    final item = state.cartItems[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: CartItemCard(item: item),
                    );
                  },
                ),
              ),
              const CartSummary(),
            ],
          );
        },
      ),
      bottomNavigationBar:context.read<CartCubit>().state.cartItems.isNotEmpty? const PlaceOrderButton(): null,
    );
  }
}