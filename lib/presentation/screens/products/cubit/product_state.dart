part of 'product_cubit.dart';

class ProductState extends Equatable {
  const ProductState({
    this.products = const [],
    this.filteredProducts = const [],
    this.categories = const [],
    this.fetchProductsStatus = ApiStatus.idle,
    this.selectedCategory = 'All',
    this.minRating = 0.0,
    this.searchQuery = '',
    this.sortBy = 'none',
    this.error = '',
    this.stockMap = const {},
  });

  final List<ProductEntity> products;
  final List<ProductEntity> filteredProducts;
  final List<String> categories;
  final ApiStatus fetchProductsStatus;
  final String selectedCategory;
  final double minRating;
  final String searchQuery;
  final String sortBy;
  final String error;
  final Map<int, int> stockMap;

  bool get isLoading => fetchProductsStatus == ApiStatus.loading;

  ProductState copyWith({
    List<ProductEntity>? products,
    List<ProductEntity>? filteredProducts,
    List<String>? categories,
    ApiStatus? fetchProductsStatus,
    String? selectedCategory,
    double? minRating,
    String? searchQuery,
    String? sortBy,
    String? error,
    Map<int, int>? stockMap,
  }) {
    return ProductState(
      products: products ?? this.products,
      filteredProducts: filteredProducts ?? this.filteredProducts,
      categories: categories ?? this.categories,
      fetchProductsStatus: fetchProductsStatus ?? this.fetchProductsStatus,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minRating: minRating ?? this.minRating,
      searchQuery: searchQuery ?? this.searchQuery,
      sortBy: sortBy ?? this.sortBy,
      error: error ?? this.error,
      stockMap: stockMap ?? this.stockMap,
    );
  }

  @override
  List<Object?> get props => [
        products,
        filteredProducts,
        categories,
        fetchProductsStatus,
        selectedCategory,
        minRating,
        searchQuery,
        sortBy,
        error,
        stockMap,
      ];
}
