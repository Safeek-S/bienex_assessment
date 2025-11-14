import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/data/core/api_constants.dart';
import 'package:mobile_ecomm_app/data/data_sources/local/cart_local_data_source.dart';
import 'package:mobile_ecomm_app/data/data_sources/local/order_local_data_source.dart';
import 'package:mobile_ecomm_app/data/data_sources/local/stock_local_data_source.dart';
import 'package:mobile_ecomm_app/data/data_sources/remote/product_remote_data_source.dart';
import 'package:mobile_ecomm_app/data/models/cart_item_model.dart';
import 'package:mobile_ecomm_app/data/models/order_model.dart';
import 'package:mobile_ecomm_app/data/models/stock_model.dart';
import 'package:mobile_ecomm_app/data/repository_impl/cart_repository_impl.dart';
import 'package:mobile_ecomm_app/data/repository_impl/order_repository_impl.dart';
import 'package:mobile_ecomm_app/data/repository_impl/product_repository_impl.dart';
import 'package:mobile_ecomm_app/data/repository_impl/stock_repository_impl.dart';
import 'package:mobile_ecomm_app/domain/repositories/cart_repository.dart';
import 'package:mobile_ecomm_app/domain/repositories/order_repository.dart';
import 'package:mobile_ecomm_app/domain/repositories/product_repository.dart';
import 'package:mobile_ecomm_app/domain/repositories/stock_repository.dart';
import 'package:mobile_ecomm_app/domain/use_cases/cart_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/order_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/product_use_case.dart';
import 'package:mobile_ecomm_app/domain/use_cases/stock_use_case.dart';
import 'package:mobile_ecomm_app/utils/notification_service.dart';

final getItInstance = GetIt.I;

class DependencyInjection {
  static Future<void> initializeInjection() async {
    // Initialize Hive
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(CartItemModelAdapter());
    Hive.registerAdapter(OrderItemModelAdapter());
    Hive.registerAdapter(OrderModelAdapter());
    Hive.registerAdapter(StockModelAdapter());

    // Open boxes
    final cartBox = await Hive.openBox<CartItemModel>(ApiConstants.cartBoxName);
    final orderBox = await Hive.openBox<OrderModel>(ApiConstants.orderBoxName);
    final stockBox = await Hive.openBox<StockModel>(ApiConstants.stockBoxName);
    final themeBox = await Hive.openBox(ApiConstants.themeBoxName);

    // Initialize notification service
    final notificationService = NotificationService();
    await notificationService.initialize();

    // Register boxes
    getItInstance
      ..registerLazySingleton<Box<CartItemModel>>(() => cartBox)
      ..registerLazySingleton<Box<OrderModel>>(() => orderBox)
      ..registerLazySingleton<Box<StockModel>>(() => stockBox)
      ..registerLazySingleton<Box>(() => themeBox)
      
      ..registerLazySingleton<NotificationService>(() => notificationService)

      ..registerLazySingleton<Dio>(() => Dio())

      ..registerLazySingleton<ProductRemoteDataSource>(
        () => ProductRemoteDataSourceImpl(getItInstance<Dio>()),
      )
      ..registerLazySingleton<CartLocalDataSource>(
        () => CartLocalDataSourceImpl(getItInstance<Box<CartItemModel>>()),
      )
      ..registerLazySingleton<OrderLocalDataSource>(
        () => OrderLocalDataSourceImpl(getItInstance<Box<OrderModel>>()),
      )
      ..registerLazySingleton<StockLocalDataSource>(
        () => StockLocalDataSourceImpl(getItInstance<Box<StockModel>>()),
      )

      ..registerLazySingleton<ProductRepository>(
        () => ProductRepositoryImpl(
          remoteDataSource: getItInstance<ProductRemoteDataSource>(),
        ),
      )
      ..registerLazySingleton<CartRepository>(
        () => CartRepositoryImpl(
          localDataSource: getItInstance<CartLocalDataSource>(),
        ),
      )
      ..registerLazySingleton<OrderRepository>(
        () => OrderRepositoryImpl(
          localDataSource: getItInstance<OrderLocalDataSource>(),
        ),
      )
      ..registerLazySingleton<StockRepository>(
        () => StockRepositoryImpl(
          localDataSource: getItInstance<StockLocalDataSource>(),
        ),
      )

      ..registerLazySingleton<ProductUseCase>(
        () => ProductUseCase(getItInstance<ProductRepository>()),
      )
      ..registerLazySingleton<CartUseCase>(
        () => CartUseCase(getItInstance<CartRepository>()),
      )
      ..registerLazySingleton<OrderUseCase>(
        () => OrderUseCase(getItInstance<OrderRepository>()),
      )
      ..registerLazySingleton<StockUseCase>(
        () => StockUseCase(getItInstance<StockRepository>()),
      );
  }
}
