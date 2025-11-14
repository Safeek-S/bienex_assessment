  import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../products/cubit/product_cubit.dart';
import 'product_grid_card.dart';
import 'product_list_tile.dart';

class ProductsGridView extends StatelessWidget {
  const ProductsGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      buildWhen: (previous, current) =>
          previous.filteredProducts != current.filteredProducts ||
          previous.stockMap != current.stockMap,
      builder: (context, state) {
        return GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: state.filteredProducts.length,
          itemBuilder: (context, index) {
            final product = state.filteredProducts[index];
            final stock = state.stockMap[product.id] ?? 0;
            return ProductGridCard(product: product, stock: stock);
          },
        );
      },
    );
  }
}

class ProductsListView extends StatelessWidget {
  const ProductsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      buildWhen: (previous, current) =>
          previous.filteredProducts != current.filteredProducts ||
          previous.stockMap != current.stockMap,
      builder: (context, state) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: state.filteredProducts.length,
          itemBuilder: (context, index) {
            final product = state.filteredProducts[index];
            final stock = state.stockMap[product.id] ?? 0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ProductListTile(product: product, stock: stock),
            );
          },
        );
      },
    );
  }
}
