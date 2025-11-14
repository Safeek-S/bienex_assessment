import 'package:equatable/equatable.dart';

import '../../data/models/cart_item_model.dart';

class CartItemEntity extends Equatable {
  final int productId;
  final String title;
  final double price;
  final String image;
  final int quantity;

  const CartItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.image,
    required this.quantity,
  });

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [productId, title, price, image, quantity];

}


  CartItemModel mapEntityToModel(CartItemEntity entity) {
  return CartItemModel(
    productId: entity.productId,
    title: entity.title,
    price: entity.price,
    image: entity.image,
    quantity: entity.quantity,
  );
}