import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final num price;
  final num? priceAfterDiscount;
  final String imageCover;
  final List<String> images;
  final num ratingsAverage;
  final int ratingsQuantity;
  final int quantity;
  final int sold;
  final String? categoryId;
  final String? categoryName;
  final String? brandId;
  final String? brandName;

  const ProductEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    this.priceAfterDiscount,
    required this.imageCover,
    required this.images,
    required this.ratingsAverage,
    required this.ratingsQuantity,
    required this.quantity,
    required this.sold,
    this.categoryId,
    this.categoryName,
    this.brandId,
    this.brandName,
  });

  num get finalPrice => hasDiscount ? priceAfterDiscount! : price;

  bool get hasDiscount =>
      priceAfterDiscount != null && priceAfterDiscount! < price;

  int get discountPercentage {
    if (!hasDiscount || price == 0) return 0;
    return (((price - priceAfterDiscount!) / price) * 100).round();
  }

  bool get isOutOfStock => quantity <= 0;

  @override
  List<Object?> get props => [
    id,
    title,
    description,
    price,
    priceAfterDiscount,
    imageCover,
    images,
    ratingsAverage,
    ratingsQuantity,
    quantity,
    sold,
    categoryId,
    categoryName,
    brandId,
    brandName,
  ];
}
