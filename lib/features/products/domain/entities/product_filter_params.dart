import 'package:equatable/equatable.dart';

class ProductFilterParams extends Equatable {
  final int page;
  final int limit;
  final String? keyword; //for searching
  final List<String>? categoryIds;
  final String? brandId;
  final num? minPrice;
  final num? maxPrice;
  final String? sort;

  const ProductFilterParams({
    this.page = 1,
    this.limit = 10,
    this.keyword,
    this.categoryIds,
    this.brandId,
    this.minPrice,
    this.maxPrice,
    this.sort,
  });

  bool get hasActiveFilters =>
      (categoryIds != null && categoryIds!.isNotEmpty) ||
      brandId != null ||
      minPrice != null ||
      maxPrice != null ||
      sort != null;

  ProductFilterParams copyWith({
    int? page,
    int? limit,
    String? keyword,
    List<String>? categoryIds,
    String? brandId,
    num? minPrice,
    num? maxPrice,
    String? sort,
    bool clearKeyword = false,
    bool clearCategories = false,
    bool clearBrand = false,
    bool clearPrice = false,
    bool clearSort = false,
  }) {
    return ProductFilterParams(
      page: page ?? this.page,
      limit: limit ?? this.limit,
      keyword: clearKeyword ? null : (keyword ?? this.keyword),
      categoryIds: clearCategories ? null : (categoryIds ?? this.categoryIds),
      brandId: clearBrand ? null : (brandId ?? this.brandId),
      minPrice: clearPrice ? null : (minPrice ?? this.minPrice),
      maxPrice: clearPrice ? null : (maxPrice ?? this.maxPrice),
      sort: clearSort ? null : (sort ?? this.sort),
    );
  }

  @override
  List<Object?> get props => [
    page,
    limit,
    keyword,
    categoryIds,
    brandId,
    minPrice,
    maxPrice,
    sort,
  ];
}
