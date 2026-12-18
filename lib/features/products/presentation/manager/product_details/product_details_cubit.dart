import 'package:e_commerce/features/products/domain/entities/product_entity.dart';
import 'package:e_commerce/features/products/domain/use_cases/get_product_details_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUseCase _getProductDetailsUseCase;

  ProductDetailsCubit(this._getProductDetailsUseCase)
    : super(const ProductDetailsInitial());

  Future<void> getProductDetails(String productId) async {
    emit(const ProductDetailsLoading());

    final result = await _getProductDetailsUseCase(productId);

    result.fold(
      (failure) => emit(ProductDetailsFailure(errorMessage: failure.message)),
      (product) => emit(ProductDetailsSuccess(product: product)),
    );
  }
}
