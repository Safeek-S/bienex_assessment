import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/order_repository.dart';

class OrderUseCase {
  final OrderRepository repository;

  OrderUseCase(this.repository);

  Future<void> placeOrder({
    required String orderId,
    required List<OrderItemEntity> items,
    required double totalAmount,
  }) {
    return repository.placeOrder(
      orderId: orderId,
      items: items,
      totalAmount: totalAmount,
    );
  }

  Future<List<OrderEntity>> getOrders() {
    return repository.getOrders();
  }
}
