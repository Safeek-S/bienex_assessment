import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_ecomm_app/presentation/screens/order_summary/cubit/order_cubit.dart';

import 'widgets/empty_summary.dart';
import 'widgets/order_list.dart';
import 'widgets/revenue_chart.dart';
import 'widgets/summary_card.dart';

@RoutePage()
class OrderSummaryScreen extends StatefulWidget {
  const OrderSummaryScreen({super.key});

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}

class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<OrderCubit>().fetchOrders();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Summary'),
        elevation: 0,
      ),
      body: BlocBuilder<OrderCubit, OrderState>(
        buildWhen: (p, c) =>
            p.orders != c.orders || p.fetchOrdersStatus != c.fetchOrdersStatus,
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.orders.isEmpty) {
            return const EmptySummary();
          }

          return const SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 32,
              children: [
                SummaryCards(),
                RevenueChart(),
                OrderList(),
              ],
            ),
          );
        },
      ),
    );
  }
}
