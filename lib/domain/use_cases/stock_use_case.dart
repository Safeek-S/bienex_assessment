import 'package:mobile_ecomm_app/domain/repositories/stock_repository.dart';

class StockUseCase {
  final StockRepository repository;

  StockUseCase(this.repository);

  Future<void> initializeStock(int productId) {
    return repository.initializeStock(productId);
  }

  Future<int> getStock(int productId) {
    return repository.getStock(productId);
  }

  Future<void> updateStock(int productId, int quantity) {
    return repository.updateStock(productId, quantity);
  }

  Future<void> reduceStock(int productId, int quantity) {
    return repository.reduceStock(productId, quantity);
  }
}
