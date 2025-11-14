import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/data/models/cart_item_model.dart';
import 'package:mobile_ecomm_app/domain/entities/cart_item_entity.dart';

abstract class CartLocalDataSource {
  Future<List<CartItemEntity>> getCartItems();
  Future<void> addToCart(CartItemModel item );
  Future<void> updateCartItem(int productId, int quantity);
  Future<void> removeFromCart(int productId);
  Future<void> clearCart();
}

class CartLocalDataSourceImpl implements CartLocalDataSource {
  final Box<CartItemModel> cartBox;

  CartLocalDataSourceImpl(this.cartBox);

  @override
  Future<List<CartItemEntity>> getCartItems() async {
    final items = cartBox.values.toList();
    return items
        .map((item) => CartItemEntity(
              productId: item.productId,
              title: item.title,
              price: item.price,
              image: item.image,
              quantity: item.quantity,
            ))
        .toList();
  }

  @override
  Future<void> addToCart(CartItemModel item) async {

    final existingItem = cartBox.values.firstWhere(
      (i) => i.productId == item.productId,
      orElse: () => CartItemModel(
        productId: -1,
        title: '',
        price: 0,
        image: '',
        quantity: 0,
      ),
    );

    if (existingItem.productId != -1) {
      existingItem.quantity += item.quantity;
      await existingItem.save();
    } else {
      await cartBox.add(item);
    }
  }

  @override
  Future<void> updateCartItem(int productId, int quantity) async {
    final item = cartBox.values.firstWhere(
      (i) => i.productId == productId,
    );
    item.quantity = quantity;
    await item.save();
  }

  @override
  Future<void> removeFromCart(int productId) async {
    final key = cartBox.keys.firstWhere(
      (key) => cartBox.get(key)!.productId == productId,
    );
    await cartBox.delete(key);
  }

  @override
  Future<void> clearCart() async {
    await cartBox.clear();
  }
}
