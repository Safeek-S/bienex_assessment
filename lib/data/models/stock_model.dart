import 'package:hive/hive.dart';

part 'stock_model.g.dart';

@HiveType(typeId: 3)
class StockModel extends HiveObject {
  @HiveField(0)
  final int productId;

  @HiveField(1)
  int availableStock;

  StockModel({
    required this.productId,
    required this.availableStock,
  });
}
