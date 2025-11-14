part of 'order_cubit.dart';

class OrderState extends Equatable {
  const OrderState({
    this.orders = const [],
    this.fetchOrdersStatus = ApiStatus.idle,
    this.error = '',
  });

  final List<OrderEntity> orders;
  final ApiStatus fetchOrdersStatus;
  final String error;

  bool get isLoading => fetchOrdersStatus == ApiStatus.loading;

  double get totalRevenue => orders.fold(
        0.0,
        (sum, order) => sum + order.totalAmount,
      );

  int get totalOrders => orders.length;

  Map<String, double> get categoryRevenue {
    final Map<String, double> revenue = {};
    for (var order in orders) {
      for (var item in order.items) {
        final amount = item.totalPrice;
        revenue[item.title] = (revenue[item.title] ?? 0) + amount;
      }
    }
    return revenue;
  }

  OrderState copyWith({
    List<OrderEntity>? orders,
    ApiStatus? fetchOrdersStatus,
    String? error,
  }) {
    return OrderState(
      orders: orders ?? this.orders,
      fetchOrdersStatus: fetchOrdersStatus ?? this.fetchOrdersStatus,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        orders,
        fetchOrdersStatus,
        error,
      ];
}
