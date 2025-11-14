import 'package:mobile_ecomm_app/domain/entities/cart_item_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/cart_repository.dart';

class CartUseCase {
  final CartRepository repository;

  CartUseCase(this.repository);

  Future<List<CartItemEntity>> getCartItems() {
    return repository.getCartItems();
  }

  Future<void> addToCart({
    required CartItemEntity item
  }) {
    return repository.addToCart(
      item: item,
    );
  }

  Future<void> updateCartItem(int productId, int quantity) {
    return repository.updateCartItem(productId, quantity);
  }

  Future<void> removeFromCart(int productId) {
    return repository.removeFromCart(productId);
  }

  Future<void> clearCart() {
    return repository.clearCart();
  }
}
