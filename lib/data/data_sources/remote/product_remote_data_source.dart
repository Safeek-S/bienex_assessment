import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:mobile_ecomm_app/data/core/api_constants.dart';
import 'package:mobile_ecomm_app/data/models/product_model.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/server_error_entity.dart';

abstract class ProductRemoteDataSource {
  Future<Either<ServerErrorEntity, List<ProductEntity>>> fetchProducts();
  Future<Either<ServerErrorEntity, List<String>>> fetchCategories();
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSourceImpl(this.dio);

  @override
  Future<Either<ServerErrorEntity, List<ProductEntity>>> fetchProducts() async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.productsEndpoint}',
      );

      final data = (response.data as List)
          .map((productJson) => ProductModel.fromJson(productJson))
          .toList();

      return right(data);
    } catch (e) {
      return left(
        ServerErrorEntity(
          errorMessage: e.toString(),
          success: false,
        ),
      );
    }
  }

  @override
  Future<Either<ServerErrorEntity, List<String>>> fetchCategories() async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.categoriesEndpoint}',
      );

      final data = (response.data as List).map((e) => e.toString()).toList();

      return right(data);
    } catch (e) {
      return left(
        ServerErrorEntity(
          errorMessage: e.toString(),
          success: false,
        ),
      );
    }
  }
}
