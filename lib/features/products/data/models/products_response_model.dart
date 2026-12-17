import 'package:json_annotation/json_annotation.dart';
import '../../../../core/entities/paginated_data.dart';
import '../../domain/entities/product_entity.dart';
import 'product_model.dart';

part 'products_response_model.g.dart';

@JsonSerializable()
class ProductsResponseModel {
  final int? results;
  final Map<String, dynamic>? metadata;
  final List<ProductModel>? data;

  const ProductsResponseModel({this.results, this.metadata, this.data});

  factory ProductsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ProductsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductsResponseModelToJson(this);
}

extension ProductsResponseModelMapper on ProductsResponseModel {
  PaginatedData<ProductEntity> toPaginatedEntity() {
    return PaginatedData<ProductEntity>(
      items: (data ?? const []).map((item) => item.toEntity()).toList(),
      currentPage: (metadata?['currentPage'] as num?)?.toInt() ?? 1,
      totalPages: (metadata?['numberOfPages'] as num?)?.toInt() ?? 1,
    );
  }
}
