import 'package:mobile_ecomm_app/data/data_sources/local/cart_local_data_source.dart';
import 'package:mobile_ecomm_app/domain/entities/cart_item_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<List<CartItemEntity>> getCartItems() async {
    return localDataSource.getCartItems();
  }

  @override
  Future<void> addToCart({
   required CartItemEntity item
  }) async {
    final cartItemModel = mapEntityToModel(item); // entity → model
    await localDataSource.addToCart(cartItemModel);
  }

  @override
  Future<void> updateCartItem(int productId, int quantity) async {
    await localDataSource.updateCartItem(productId, quantity);
  }

  @override
  Future<void> removeFromCart(int productId) async {
    await localDataSource.removeFromCart(productId);
  }

  @override
  Future<void> clearCart() async {
    await localDataSource.clearCart();
  }
}
