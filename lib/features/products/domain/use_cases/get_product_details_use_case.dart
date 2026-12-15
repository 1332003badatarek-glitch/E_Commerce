import 'package:dartz/dartz.dart';
import 'package:e_commerce/core/errors/failure.dart';
import 'package:e_commerce/features/products/domain/repos/products_repo.dart';
import '../entities/product_entity.dart';

class GetProductDetailsUseCase {
  final ProductsRepository repository;

  const GetProductDetailsUseCase(this.repository);

  Future<Either<Failure, ProductEntity>> call({
    required String productId,
  }) async {
    final result = await repository.getProductDetails(productId: productId);

    return result.map((product) {
      final calculatedStock = (product.quantity - product.sold).clamp(
        0,
        product.quantity,
      );
      return product.copyWith(availableStock: calculatedStock);
    });
  }
}
