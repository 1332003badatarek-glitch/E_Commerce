import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/products/domain/repos/products_repo.dart';
import '../../../../core/entities/paginated_data.dart';
import '../entities/product_entity.dart';
import '../entities/product_filter_params.dart';

class GetProductsUseCase {
  final ProductsRepository repository;

  const GetProductsUseCase(this.repository);

  Future<Either<Failure, PaginatedData<ProductEntity>>> call({
    ProductFilterParams params = const ProductFilterParams(),
  }) async {
    return await repository.getProducts(params: params);
  }
}
