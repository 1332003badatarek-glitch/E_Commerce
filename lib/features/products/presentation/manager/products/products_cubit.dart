import 'package:e_commerce/features/products/domain/entities/product_entity.dart';
import 'package:e_commerce/features/products/domain/entities/product_filter_params.dart';
import 'package:e_commerce/features/products/domain/use_cases/get_products_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/entities/paginated_data.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  final GetProductsUseCase _getProductsUseCase;
  ProductsCubit(this._getProductsUseCase) : super(const ProductsInitial());

  Future<void> getProducts({ProductFilterParams? params}) async {
    final currentState = state;
    final baseParams =
        params ??
        (currentState is ProductsSuccess
            ? currentState.currentParams
            : const ProductFilterParams());

    final currentParams = baseParams.copyWith(page: 1);

    emit(const ProductsLoading());

    final result = await _getProductsUseCase(params: currentParams);

    result.fold(
      (failure) => emit(ProductsFailure(errorMessage: failure.message)),
      (paginatedData) => emit(
        ProductsSuccess(
          paginatedData: paginatedData,
          currentParams: currentParams,
        ),
      ),
    );
  }

  Future<void> loadMoreProducts() async {
    final currentState = state;
    if (currentState is! ProductsSuccess ||
        !currentState.hasNextPage ||
        currentState.isLoadingMore) {
      return;
    }

    emit(currentState.copyWith(isLoadingMore: true, clearError: true));

    final nextParams = currentState.currentParams.copyWith(
      page: currentState.currentParams.page + 1,
    );

    final result = await _getProductsUseCase(params: nextParams);

    result.fold(
      (failure) => emit(
        currentState.copyWith(
          isLoadingMore: false,
          paginationError: failure.message,
        ),
      ),
      (newPage) => emit(
        currentState.copyWith(
          isLoadingMore: false,
          currentParams: nextParams,
          paginatedData: PaginatedData<ProductEntity>(
            items: [...currentState.products, ...newPage.items],
            currentPage: newPage.currentPage,
            totalPages: newPage.totalPages,
          ),
        ),
      ),
    );
  }
}
