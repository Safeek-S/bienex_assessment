import 'package:hive_flutter/hive_flutter.dart';
import 'package:mobile_ecomm_app/data/core/api_constants.dart';
import 'package:mobile_ecomm_app/data/models/stock_model.dart';

abstract class StockLocalDataSource {
  Future<void> initializeStock(int productId);
  Future<int> getStock(int productId);
  Future<void> updateStock(int productId, int quantity);
  Future<void> reduceStock(int productId, int quantity);
}

class StockLocalDataSourceImpl implements StockLocalDataSource {
  final Box<StockModel> stockBox;

  StockLocalDataSourceImpl(this.stockBox);

  @override
  Future<void> initializeStock(int productId) async {
    final existingStock = stockBox.values.firstWhere(
      (stock) => stock.productId == productId,
      orElse: () => StockModel(productId: -1, availableStock: 0),
    );

    if (existingStock.productId == -1) {
      await stockBox.add(
        StockModel(
          productId: productId,
          availableStock: ApiConstants.initialStock,
        ),
      );
    }
  }

  @override
  Future<int> getStock(int productId) async {
    final stock = stockBox.values.firstWhere(
      (stock) => stock.productId == productId,
      orElse: () => StockModel(
        productId: productId,
        availableStock: ApiConstants.initialStock,
      ),
    );
    
    if (stock.productId == -1) {
      await initializeStock(productId);
      return ApiConstants.initialStock;
    }
    
    return stock.availableStock;
  }

  @override
  Future<void> updateStock(int productId, int quantity) async {
    final stock = stockBox.values.firstWhere(
      (stock) => stock.productId == productId,
    );
    stock.availableStock = quantity;
    await stock.save();
  }

  @override
  Future<void> reduceStock(int productId, int quantity) async {
    final stock = stockBox.values.firstWhere(
      (stock) => stock.productId == productId,
    );
    stock.availableStock -= quantity;
    await stock.save();
  }
}
