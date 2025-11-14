import 'package:mobile_ecomm_app/domain/entities/cart_item_entity.dart';

abstract class CartRepository {
  Future<List<CartItemEntity>> getCartItems();
  Future<void> addToCart({
    required CartItemEntity item
  });
  Future<void> updateCartItem(int productId, int quantity);
  Future<void> removeFromCart(int productId);
  Future<void> clearCart();
}
