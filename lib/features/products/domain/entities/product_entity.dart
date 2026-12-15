class ProductEntity {
  final String id;
  final String title;
  final String description;
  final num price;
  final num? priceAfterDiscount;
  final String imageCover;
  final List<String> images;
  final num ratingsAverage;
  final int ratingsQuantity;
  final int availableStock;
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
    required this.availableStock,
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

  bool get isOutOfStock => availableStock <= 0;

  ProductEntity copyWith({int? availableStock}) {
    return ProductEntity(
      id: id,
      title: title,
      description: description,
      price: price,
      priceAfterDiscount: priceAfterDiscount,
      imageCover: imageCover,
      images: images,
      ratingsAverage: ratingsAverage,
      ratingsQuantity: ratingsQuantity,
      availableStock: availableStock ?? this.availableStock,
      quantity: quantity,
      sold: sold,
      categoryId: categoryId,
      categoryName: categoryName,
      brandId: brandId,
      brandName: brandName,
    );
  }
}
