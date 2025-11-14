abstract class StockRepository {
  Future<void> initializeStock(int productId);
  Future<int> getStock(int productId);
  Future<void> updateStock(int productId, int quantity);
  Future<void> reduceStock(int productId, int quantity);
}
