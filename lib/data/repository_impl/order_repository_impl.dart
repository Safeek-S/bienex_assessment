import 'package:mobile_ecomm_app/data/data_sources/local/order_local_data_source.dart';
import 'package:mobile_ecomm_app/data/models/order_model.dart';
import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/order_repository.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderLocalDataSource localDataSource;

  OrderRepositoryImpl({required this.localDataSource});

  @override
  Future<void> placeOrder({
    required String orderId,
    required List<OrderItemEntity> items,
    required double totalAmount,
  }) async {
    final orderItems = items
        .map((item) => OrderItemModel(
              productId: item.productId,
              title: item.title,
              price: item.price,
              quantity: item.quantity,
              image: item.image,
            ))
        .toList();

    final order = OrderModel(
      orderId: orderId,
      items: orderItems,
      totalAmount: totalAmount,
      orderDate: DateTime.now(),
    );

    await localDataSource.saveOrder(order);
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    return localDataSource.getOrders();
  }
}
