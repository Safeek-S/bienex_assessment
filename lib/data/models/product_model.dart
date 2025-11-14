import 'package:json_annotation/json_annotation.dart';
import 'package:mobile_ecomm_app/domain/entities/product_entity.dart';

part 'product_model.g.dart';


@JsonSerializable()
class RatingModel extends RatingEntity {
  const RatingModel({
    required super.rate,
    required super.count,
  });

  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      _$RatingModelFromJson(json);

  Map<String, dynamic> toJson() => _$RatingModelToJson(this);
}



@JsonSerializable()
class ProductModel extends ProductEntity {
  @override
  final RatingModel rating; // redefine as concrete type

  const ProductModel({
    required super.id,
    required super.title,
    required super.price,
    required super.description,
    required super.category,
    required super.image,
    required this.rating,
  }) : super(rating: rating);

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
