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
    final result = await repository.getProducts(params: params);

    return result.map((paginatedData) {
      final processedItems = paginatedData.items.map(_applyStockRules).toList();
      return PaginatedData<ProductEntity>(
        items: processedItems,
        currentPage: paginatedData.currentPage,
        totalPages: paginatedData.totalPages,
      );
    });
  }

  ProductEntity _applyStockRules(ProductEntity product) {
    final calculatedStock = (product.quantity - product.sold).clamp(
      0,
      product.quantity,
    );
    return product.copyWith(availableStock: calculatedStock);
  }
}
