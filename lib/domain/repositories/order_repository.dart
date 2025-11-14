import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';

abstract class OrderRepository {
  Future<void> placeOrder({
    required String orderId,
    required List<OrderItemEntity> items,
    required double totalAmount,
  });
  Future<List<OrderEntity>> getOrders();
}
