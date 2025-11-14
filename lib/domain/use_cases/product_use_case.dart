import 'package:dartz/dartz.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/server_error_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/product_repository.dart';

class ProductUseCase {
  final ProductRepository repository;

  ProductUseCase(this.repository);

  Future<Either<ServerErrorEntity, List<ProductEntity>>> getProducts() {
    return repository.getProducts();
  }

  Future<Either<ServerErrorEntity, List<String>>> getCategories() {
    return repository.getCategories();
  }
}
