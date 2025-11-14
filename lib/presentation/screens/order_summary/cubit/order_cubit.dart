import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/domain/entities/order_entity.dart';
import 'package:mobile_ecomm_app/domain/use_cases/order_use_case.dart';
import 'package:mobile_ecomm_app/utils/app_enums.dart';

part 'order_state.dart';

class OrderCubit extends Cubit<OrderState> {
  final OrderUseCase orderUseCase;

  OrderCubit({required this.orderUseCase}) : super(const OrderState());

  void safeEmit(OrderState newState) {
    if (!isClosed) emit(newState);
  }

  Future<void> fetchOrders() async {
    safeEmit(state.copyWith(
      fetchOrdersStatus: ApiStatus.loading,
      error: '',
    ));

    try {
      final orders = await orderUseCase.getOrders();
      safeEmit(state.copyWith(
        orders: orders,
        fetchOrdersStatus: ApiStatus.success,
      ));
    } catch (e) {
      safeEmit(state.copyWith(
        fetchOrdersStatus: ApiStatus.error,
        error: e.toString(),
      ));
    }
  }

}
