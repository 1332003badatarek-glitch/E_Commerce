import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/products/domain/repos/products_repo.dart';
import '../entities/product_entity.dart';

class GetProductDetailsUseCase {
  final ProductsRepo repository;

  const GetProductDetailsUseCase(this.repository);

  Future<Either<Failure, ProductEntity>> call({
    required String productId,
  }) async {
    return await repository.getProductDetails(productId);
  }
}
