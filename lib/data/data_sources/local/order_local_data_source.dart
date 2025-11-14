import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/data/models/order_model.dart';
import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';

abstract class OrderLocalDataSource {
  Future<void> saveOrder(OrderModel order);
  Future<List<OrderEntity>> getOrders();
}

class OrderLocalDataSourceImpl implements OrderLocalDataSource {
  final Box<OrderModel> orderBox;

  OrderLocalDataSourceImpl(this.orderBox);

  @override
  Future<void> saveOrder(OrderModel order) async {
    await orderBox.add(order);
  }

  @override
  Future<List<OrderEntity>> getOrders() async {
    final orders = orderBox.values.toList();
    return orders
        .map((order) => OrderEntity(
              orderId: order.orderId,
              items: order.items
                  .map((item) => OrderItemEntity(
                        productId: item.productId,
                        title: item.title,
                        price: item.price,
                        quantity: item.quantity,
                        image: item.image,
                      ))
                  .toList(),
              totalAmount: order.totalAmount,
              orderDate: order.orderDate,
            ))
        .toList();
  }
}
