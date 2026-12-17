import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/entities/paginated_data.dart';
import 'package:e_commerce/core/errors/error_handler.dart';
import 'package:e_commerce/core/errors/exceptions.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/products/data/data_source/remote/products_api_service.dart';
import 'package:e_commerce/features/products/data/models/product_model.dart';
import 'package:e_commerce/features/products/data/models/products_response_model.dart';
import 'package:e_commerce/features/products/domain/entities/product_entity.dart';
import 'package:e_commerce/features/products/domain/entities/product_filter_params.dart';
import 'package:e_commerce/features/products/domain/repos/products_repo.dart';

class ProductsRepoImpl implements ProductsRepo {
  final ProductsApiService _productsApiService;

  ProductsRepoImpl(this._productsApiService);

  @override
  Future<Either<Failure, PaginatedData<ProductEntity>>> getProducts({
    ProductFilterParams params = const ProductFilterParams(),
  }) async {
    try {
      final response = await _productsApiService.getProducts(
        params.toQueryMap(),
      );

      return Right(response.toPaginatedEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }

  @override
  Future<Either<Failure, ProductEntity>> getProductDetails(
    String productId,
  ) async {
    try {
      final response = await _productsApiService.getProductDetails(productId);

      if (response.data == null) {
        throw const ServerException(
          message: 'Product details are missing from server response.',
        );
      }

      return Right(response.data!.toEntity());
    } catch (error) {
      return Left(ErrorHandler.handle(error));
    }
  }
}

extension ProductFilterParamsMapper on ProductFilterParams {
  Map<String, dynamic> toQueryMap() {
    return {
      'page': page,
      'limit': limit,
      if (keyword != null && keyword!.trim().isNotEmpty)
        'keyword': keyword!.trim(),
      if (categoryIds != null && categoryIds!.isNotEmpty)
        'category[in]': categoryIds,
      if (brandId != null && brandId!.trim().isNotEmpty)
        'brand': brandId!.trim(),
      if (minPrice != null) 'price[gte]': minPrice,
      if (maxPrice != null) 'price[lte]': maxPrice,
      if (sort != null && sort!.trim().isNotEmpty) 'sort': sort!.trim(),
    };
  }
}
