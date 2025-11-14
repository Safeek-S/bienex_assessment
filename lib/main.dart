import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/dependency_injection/dependency_injection.dart';
import 'package:mobile_ecomm_app/domain/use_cases/cart_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/order_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/product_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/stock_use_case.dart';
import 'package:mobile_ecomm_app/presentation/screens/home/cubit/theme_cubit.dart';
import 'package:mobile_ecomm_app/presentation/routes/app_router.dart';
import 'package:mobile_ecomm_app/presentation/screens/cart/cubit/cart_cubit.dart';
import 'package:mobile_ecomm_app/presentation/screens/order_summary/cubit/order_cubit.dart';
import 'package:mobile_ecomm_app/presentation/screens/products/cubit/product_cubit.dart';
import 'package:mobile_ecomm_app/utils/notification_service.dart';
import 'package:timezone/data/latest.dart' as tz;

import 'utils/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);


  tz.initializeTimeZones();

  await DependencyInjection.initializeInjection();

  runApp(const ECommerceApp());
}

class ECommerceApp extends StatelessWidget {
  const ECommerceApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = AppRouter();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(themeBox: getItInstance<Box>()),
        ),
        BlocProvider(
          create: (_) => ProductCubit(
            productUseCase: getItInstance<ProductUseCase>(),
            stockUseCase: getItInstance<StockUseCase>(),
          ),
        ),
        BlocProvider(
          create: (_) => CartCubit(
            cartUseCase: getItInstance<CartUseCase>(),
            stockUseCase: getItInstance<StockUseCase>(),
            orderUseCase: getItInstance<OrderUseCase>(),
            notificationService: getItInstance<NotificationService>(),
          ),
        ),
        BlocProvider(
          create: (_) => OrderCubit(
            orderUseCase: getItInstance<OrderUseCase>(),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'E-Commerce App',
            themeMode: state.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            routerConfig: appRouter.config(),
          );
        },
      ),
    );
  }
}