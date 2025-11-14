part of 'cart_cubit.dart';

class CartState extends Equatable {
  const CartState({
    this.cartItems = const [],
    this.fetchCartStatus = ApiStatus.idle,
    this.addToCartStatus = ApiStatus.idle,
    this.updateCartStatus = ApiStatus.idle,
    this.placeOrderStatus = ApiStatus.idle,
    this.error = '',
  });

  final List<CartItemEntity> cartItems;
  final ApiStatus fetchCartStatus;
  final ApiStatus addToCartStatus;
  final ApiStatus updateCartStatus;
  final ApiStatus placeOrderStatus;
  final String error;

  bool get isLoading => fetchCartStatus == ApiStatus.loading;
  bool get isAddingToCart => addToCartStatus == ApiStatus.loading;
  bool get isUpdating => updateCartStatus == ApiStatus.loading;
  bool get isPlacingOrder => placeOrderStatus == ApiStatus.loading;

  double get totalAmount => cartItems.fold(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );

  int get totalItems => cartItems.fold(
        0,
        (sum, item) => sum + item.quantity,
      );

  CartState copyWith({
    List<CartItemEntity>? cartItems,
    ApiStatus? fetchCartStatus,
    ApiStatus? addToCartStatus,
    ApiStatus? updateCartStatus,
    ApiStatus? placeOrderStatus,
    String? error,
  }) {
    return CartState(
      cartItems: cartItems ?? this.cartItems,
      fetchCartStatus: fetchCartStatus ?? this.fetchCartStatus,
      addToCartStatus: addToCartStatus ?? this.addToCartStatus,
      updateCartStatus: updateCartStatus ?? this.updateCartStatus,
      placeOrderStatus: placeOrderStatus ?? this.placeOrderStatus,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        cartItems,
        fetchCartStatus,
        addToCartStatus,
        updateCartStatus,
        placeOrderStatus,
        error,
      ];
}
