import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/product_entity.dart';

part 'product_model.g.dart';

@JsonSerializable()
class ProductModel {
  @JsonKey(name: '_id')
  final String? id;
  final String? title;
  final String? description;
  final num? price;
  final num? priceAfterDiscount;
  final String? imageCover;
  final List<String>? images;
  final num? ratingsAverage;
  final int? ratingsQuantity;
  final int? quantity;
  final int? sold;
  final Map<String, dynamic>? category;
  final Map<String, dynamic>? brand;

  const ProductModel({
    this.id,
    this.title,
    this.description,
    this.price,
    this.priceAfterDiscount,
    this.imageCover,
    this.images,
    this.ratingsAverage,
    this.ratingsQuantity,
    this.quantity,
    this.sold,
    this.category,
    this.brand,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

extension ProductModelMapper on ProductModel {
  ProductEntity toEntity() {
    return ProductEntity(
      id: id ?? '',
      title: title ?? '',
      description: description ?? '',
      price: price ?? 0,
      priceAfterDiscount: priceAfterDiscount,
      imageCover: imageCover ?? '',
      images: images ?? const [],
      ratingsAverage: ratingsAverage ?? 0,
      ratingsQuantity: ratingsQuantity ?? 0,
      quantity: quantity ?? 0,
      sold: sold ?? 0,
      categoryId: category?['_id'] as String?,
      categoryName: category?['name'] as String?,
      brandId: brand?['_id'] as String?,
      brandName: brand?['name'] as String?,
    );
  }
}
