import 'package:mobile_ecomm_app/data/data_sources/local/stock_local_data_source.dart';
import 'package:mobile_ecomm_app/domain/repositories/stock_repository.dart';

class StockRepositoryImpl implements StockRepository {
  final StockLocalDataSource localDataSource;

  StockRepositoryImpl({required this.localDataSource});

  @override
  Future<void> initializeStock(int productId) async {
    await localDataSource.initializeStock(productId);
  }

  @override
  Future<int> getStock(int productId) async {
    return localDataSource.getStock(productId);
  }

  @override
  Future<void> updateStock(int productId, int quantity) async {
    await localDataSource.updateStock(productId, quantity);
  }

  @override
  Future<void> reduceStock(int productId, int quantity) async {
    await localDataSource.reduceStock(productId, quantity);
  }
}
