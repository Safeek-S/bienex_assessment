import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/server_error_entity.dart';
import 'package:mobile_ecomm_app/domain/use_cases/product_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/stock_use_case.dart';
import 'package:mobile_ecomm_app/utils/app_enums.dart';

part 'product_state.dart';

class ProductCubit extends Cubit<ProductState> {
  final ProductUseCase productUseCase;
  final StockUseCase stockUseCase;

  ProductCubit({
    required this.productUseCase,
    required this.stockUseCase,
  }) : super(const ProductState());

  void safeEmit(ProductState newState) {
    if (!isClosed) emit(newState);
  }

  Future<void> fetchProducts() async {
    safeEmit(state.copyWith(
      fetchProductsStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final Either<ServerErrorEntity, List<ProductEntity>> result =
          await productUseCase.getProducts();

      await result.fold(
        (failure) async {
          safeEmit(state.copyWith(
            fetchProductsStatus: ApiStatus.error,
            error: failure.errorMessage,
          ));
        },
        (products) async {
          final stockMap = <int, int>{};
          for (var product in products) {
            await stockUseCase.initializeStock(product.id);
            final stock = await stockUseCase.getStock(product.id);
            stockMap[product.id] = stock;
          }

          final categoriesResult = await productUseCase.getCategories();
          final categories = categoriesResult.fold(
            (l) => <String>[],
            (r) => ['All', ...r],
          );

          safeEmit(state.copyWith(
            products: products,
            filteredProducts: products,
            categories: categories,
            stockMap: stockMap,
            fetchProductsStatus: ApiStatus.success,
          ));
        },
      );
    } catch (e) {
      safeEmit(state.copyWith(
        fetchProductsStatus: ApiStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<void> refreshStock() async {
    final stockMap = <int, int>{};
    for (var product in state.products) {
      final stock = await stockUseCase.getStock(product.id);
      stockMap[product.id] = stock;
    }
    safeEmit(state.copyWith(stockMap: stockMap));
  }

  void searchProducts(String query) {
    safeEmit(state.copyWith(searchQuery: query));
    _applyFiltersAndSort();
  }

  void filterByCategory(String category) {
    safeEmit(state.copyWith(selectedCategory: category));
    _applyFiltersAndSort();
  }

  void filterByRating(double minRating) {
    safeEmit(state.copyWith(minRating: minRating));
    _applyFiltersAndSort();
  }

  void sortProducts(String sortBy) {
    safeEmit(state.copyWith(sortBy: sortBy));
    _applyFiltersAndSort();
  }

  void _applyFiltersAndSort() {
    List<ProductEntity> filtered = List.from(state.products);

    if (state.searchQuery.isNotEmpty) {
      filtered = filtered.where((product) {
        final query = state.searchQuery.toLowerCase();
        return product.title.toLowerCase().contains(query) ||
            product.description.toLowerCase().contains(query) ||
            product.id.toString().contains(query);
      }).toList();
    }

    if (state.selectedCategory != 'All') {
      filtered = filtered
          .where((product) => product.category == state.selectedCategory)
          .toList();
    }

    if (state.minRating > 0) {
      filtered = filtered
          .where((product) => product.rating.rate >= state.minRating)
          .toList();
    }

    switch (state.sortBy) {
      case 'price_asc':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_desc':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'rating_asc':
        filtered.sort((a, b) => a.rating.rate.compareTo(b.rating.rate));
        break;
      case 'rating_desc':
        filtered.sort((a, b) => b.rating.rate.compareTo(a.rating.rate));
        break;
      default:
        break;
    }

    safeEmit(state.copyWith(filteredProducts: filtered));
  }

}
