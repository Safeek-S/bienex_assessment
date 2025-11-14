import 'package:dartz/dartz.dart';
import 'package:mobile_ecomm_app/data/data_sources/remote/product_remote_data_source.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';
import 'package:mobile_ecomm_app/domain/entities/server_error_entity.dart';
import 'package:mobile_ecomm_app/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<ServerErrorEntity, List<ProductEntity>>> getProducts() async {
    return remoteDataSource.fetchProducts();
  }

  @override
  Future<Either<ServerErrorEntity, List<String>>> getCategories() async {
    return remoteDataSource.fetchCategories();
  }
}
