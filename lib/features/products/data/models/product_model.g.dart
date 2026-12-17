// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProductModel _$ProductModelFromJson(Map<String, dynamic> json) => ProductModel(
  id: json['_id'] as String?,
  title: json['title'] as String?,
  description: json['description'] as String?,
  price: json['price'] as num?,
  priceAfterDiscount: json['priceAfterDiscount'] as num?,
  imageCover: json['imageCover'] as String?,
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
  ratingsAverage: json['ratingsAverage'] as num?,
  ratingsQuantity: (json['ratingsQuantity'] as num?)?.toInt(),
  quantity: (json['quantity'] as num?)?.toInt(),
  sold: (json['sold'] as num?)?.toInt(),
  category: json['category'] as Map<String, dynamic>?,
  brand: json['brand'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$ProductModelToJson(ProductModel instance) =>
    <String, dynamic>{
      '_id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'price': instance.price,
      'priceAfterDiscount': instance.priceAfterDiscount,
      'imageCover': instance.imageCover,
      'images': instance.images,
      'ratingsAverage': instance.ratingsAverage,
      'ratingsQuantity': instance.ratingsQuantity,
      'quantity': instance.quantity,
      'sold': instance.sold,
      'category': instance.category,
      'brand': instance.brand,
    };
