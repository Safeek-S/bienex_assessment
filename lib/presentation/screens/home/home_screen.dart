import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/presentation/screens/home/cubit/theme_cubit.dart';
import 'package:mobile_ecomm_app/presentation/routes/app_router.gr.dart';
import 'package:mobile_ecomm_app/presentation/screens/cart/cubit/cart_cubit.dart';
import 'package:mobile_ecomm_app/presentation/screens/products/cubit/product_cubit.dart';
import 'package:mobile_ecomm_app/utils/app_enums.dart';

import 'widgets/cart_icon_badge.dart';
import 'widgets/filter_and_sort_option.dart';
import 'widgets/product_list_or_grid_view.dart';
import 'widgets/search_bar.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductCubit>().fetchProducts();
      context.read<CartCubit>().fetchCartItems();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        title: const Text('Products'),
        actions: [
          const CartIconBadge(),
          IconButton(
            icon: const Icon(Icons.receipt_long),
            onPressed: () => context.router.push(const OrderSummaryRoute()),
          ),
          BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(state.isDarkMode ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
              );
            },
          ),
        ],
      ),
      body: Column(
 
        children: [
          const SearchBarField(),
          const FilterBar(),
          Expanded(
            child: BlocConsumer<ProductCubit, ProductState>(
              listenWhen: (p, c) => p.fetchProductsStatus != c.fetchProductsStatus,
              listener: (context, state) {
                if (state.fetchProductsStatus == ApiStatus.error) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.error)),
                  );
                }
              },
              buildWhen: (p, c) =>
                  p.fetchProductsStatus != c.fetchProductsStatus ||
                  p.filteredProducts != c.filteredProducts ||
                  p.stockMap != c.stockMap,
              builder: (context, state) {
                if (state.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.filteredProducts.isEmpty) {
                  return const Center(child: Text('No products found'));
                }

                return RefreshIndicator(
                  onRefresh: () => context.read<ProductCubit>().fetchProducts(),
                  child: _isGridView
                      ? const ProductsGridView()
                      : const ProductsListView(),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _isGridView = !_isGridView),
        child: Icon(_isGridView ? Icons.list : Icons.grid_view),
      ),
    );
  }

}