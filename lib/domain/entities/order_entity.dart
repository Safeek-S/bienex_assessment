import 'package:equatable/equatable.dart';

class OrderItemEntity extends Equatable {
  final int productId;
  final String title;
  final double price;
  final int quantity;
  final String image;

  const OrderItemEntity({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.image,
  });

  double get totalPrice => price * quantity;

  @override
  List<Object?> get props => [productId, title, price, quantity, image];
}

class OrderEntity extends Equatable {
  final String orderId;
  final List<OrderItemEntity> items;
  final double totalAmount;
  final DateTime orderDate;

  const OrderEntity({
    required this.orderId,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
  });

  @override
  List<Object?> get props => [orderId, items, totalAmount, orderDate];
}
