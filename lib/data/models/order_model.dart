import 'package:hive/hive.dart';

part 'order_model.g.dart';

@HiveType(typeId: 1)
class OrderItemModel {
  @HiveField(0)
  final int productId;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double price;

  @HiveField(3)
  final int quantity;

  @HiveField(4)
  final String image;

  OrderItemModel({
    required this.productId,
    required this.title,
    required this.price,
    required this.quantity,
    required this.image,
  });

  double get totalPrice => price * quantity;
}

@HiveType(typeId: 2)
class OrderModel extends HiveObject {
  @HiveField(0)
  final String orderId;

  @HiveField(1)
  final List<OrderItemModel> items;

  @HiveField(2)
  final double totalAmount;

  @HiveField(3)
  final DateTime orderDate;

  OrderModel({
    required this.orderId,
    required this.items,
    required this.totalAmount,
    required this.orderDate,
  });
}
