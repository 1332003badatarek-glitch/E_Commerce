part of 'products_cubit.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object?> get props => [];
}

final class ProductsInitial extends ProductsState {
  const ProductsInitial();
}

final class ProductsLoading extends ProductsState {
  const ProductsLoading();
}

final class ProductsSuccess extends ProductsState {
  final PaginatedData<ProductEntity> paginatedData;
  final ProductFilterParams currentParams;
  final bool isLoadingMore;
  final String? paginationError;

  const ProductsSuccess({
    required this.paginatedData,
    required this.currentParams,
    this.isLoadingMore = false,
    this.paginationError,
  });

  List<ProductEntity> get products => paginatedData.items;
  bool get hasNextPage => paginatedData.hasNextPage;

  ProductsSuccess copyWith({
    PaginatedData<ProductEntity>? paginatedData,
    ProductFilterParams? currentParams,
    bool? isLoadingMore,
    String? paginationError,
    bool clearError = false,
  }) {
    return ProductsSuccess(
      paginatedData: paginatedData ?? this.paginatedData,
      currentParams: currentParams ?? this.currentParams,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      paginationError: clearError
          ? null
          : (paginationError ?? this.paginationError),
    );
  }

  @override
  List<Object?> get props => [
    paginatedData,
    currentParams,
    isLoadingMore,
    paginationError,
  ];
}

final class ProductsFailure extends ProductsState {
  final String errorMessage;

  const ProductsFailure({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}
