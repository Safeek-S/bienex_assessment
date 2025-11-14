import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/domain/entities/cart_item_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';
import 'package:mobile_ecomm_app/domain/use_cases/cart_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/order_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/stock_use_case.dart';
import 'package:mobile_ecomm_app/utils/app_enums.dart';
import 'package:mobile_ecomm_app/utils/notification_service.dart';

part 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartUseCase cartUseCase;
  final StockUseCase stockUseCase;
  final OrderUseCase orderUseCase;
  final NotificationService notificationService;

  CartCubit({
    required this.cartUseCase,
    required this.stockUseCase,
    required this.orderUseCase,
    required this.notificationService,
  }) : super(const CartState());

  void safeEmit(CartState newState) {
    if (!isClosed) emit(newState);
  }

  Future<void> fetchCartItems() async {
    safeEmit(state.copyWith(
      fetchCartStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final items = await cartUseCase.getCartItems();
      safeEmit(state.copyWith(
        cartItems: items,
        fetchCartStatus: ApiStatus.success,
      ));
    } catch (e) {
      safeEmit(state.copyWith(
        fetchCartStatus: ApiStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<bool> addToCart(CartItemEntity item) async {
    safeEmit(state.copyWith(
      addToCartStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final availableStock = await stockUseCase.getStock(item.productId);

      final existingItem = state.cartItems.firstWhere(
        (cartItem) => cartItem.productId == item.productId,
        orElse: () => const CartItemEntity(
          productId: -1,
          title: '',
          price: 0,
          image: '',
          quantity: 0,
        ),
      );

      final currentCartQuantity =
          existingItem.productId != -1 ? existingItem.quantity : 0;

      final totalQuantity = currentCartQuantity + item.quantity;

      if (totalQuantity > availableStock) {
        safeEmit(state.copyWith(
          addToCartStatus: ApiStatus.error,
          error: 'Only $availableStock items available in stock',
        ));
        return false;
      }

      await cartUseCase.addToCart(item: item);

      await stockUseCase.reduceStock(item.productId, item.quantity);

      await fetchCartItems();

      safeEmit(state.copyWith(addToCartStatus: ApiStatus.success));
      return true;
    } catch (e) {
      safeEmit(state.copyWith(
        addToCartStatus: ApiStatus.error,
        error: e.toString(),
      ));
      return false;
    }
  }

  Future<void> updateQuantity(int productId, int newQuantity) async {
    if (newQuantity <= 0) {
      await removeItem(productId);
      return;
    }

    safeEmit(state.copyWith(
      updateCartStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final currentItem = state.cartItems.firstWhere(
        (item) => item.productId == productId,
      );

      final difference = newQuantity - currentItem.quantity;
      final availableStock = await stockUseCase.getStock(productId);

      if (difference > 0 && difference > availableStock) {
        safeEmit(state.copyWith(
          updateCartStatus: ApiStatus.error,
          error: 'Only $availableStock items available in stock',
        ));
        return;
      }

      await cartUseCase.updateCartItem(productId, newQuantity);

      if (difference > 0) {
        await stockUseCase.reduceStock(productId, difference);
      } else if (difference < 0) {
        await stockUseCase.updateStock(
          productId,
          availableStock + difference.abs(),
        );
      }

      await fetchCartItems();
      safeEmit(state.copyWith(updateCartStatus: ApiStatus.success));
    } catch (e) {
      safeEmit(state.copyWith(
        updateCartStatus: ApiStatus.error,
        error: e.toString(),
      ));
    }
  }

  Future<void> removeItem(int productId) async {
    try {
      final item = state.cartItems.firstWhere(
        (item) => item.productId == productId,
      );

      final currentStock = await stockUseCase.getStock(productId);
      await stockUseCase.updateStock(productId, currentStock + item.quantity);

      await cartUseCase.removeFromCart(productId);
      await fetchCartItems();
    } catch (e) {
      safeEmit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> placeOrder() async {
    if (state.cartItems.isEmpty) return;

    safeEmit(state.copyWith(
      placeOrderStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final orderId = 'ORD${DateTime.now().millisecondsSinceEpoch}';
      final orderItems = state.cartItems
          .map((item) => OrderItemEntity(
                productId: item.productId,
                title: item.title,
                price: item.price,
                quantity: item.quantity,
                image: item.image,
              ))
          .toList();

      await orderUseCase.placeOrder(
        orderId: orderId,
        items: orderItems,
        totalAmount: state.totalAmount,
      );

      await notificationService.showOrderPlacedNotification(
        orderId: orderId,
        totalAmount: state.totalAmount,
        itemCount: state.totalItems,
      );

      await cartUseCase.clearCart();
      await fetchCartItems();

      safeEmit(state.copyWith(placeOrderStatus: ApiStatus.success));
    } catch (e) {
      safeEmit(state.copyWith(
        placeOrderStatus: ApiStatus.error,
        error: e.toString(),
      ));
    }
  }
}
