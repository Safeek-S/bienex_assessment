import 'package:dartz/dartz.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/server_error_entity.dart';

abstract class ProductRepository {
  Future<Either<ServerErrorEntity, List<ProductEntity>>> getProducts();
  Future<Either<ServerErrorEntity, List<String>>> getCategories();
}
