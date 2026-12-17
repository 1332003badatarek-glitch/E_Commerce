import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import '../../../../core/entities/paginated_data.dart';
import '../entities/product_entity.dart';
import '../entities/product_filter_params.dart';

abstract class ProductsRepo {
  Future<Either<Failure, PaginatedData<ProductEntity>>> getProducts({
    ProductFilterParams params = const ProductFilterParams(),
  });

  Future<Either<Failure, ProductEntity>> getProductDetails(String productId);
}
