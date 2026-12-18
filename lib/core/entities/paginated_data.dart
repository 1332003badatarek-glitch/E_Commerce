import 'package:equatable/equatable.dart';

class PaginatedData<T> extends Equatable {
  final List<T> items;
  final int currentPage;
  final int totalPages;

  const PaginatedData({
    required this.items,
    required this.currentPage,
    required this.totalPages,
  });

  bool get hasNextPage => currentPage < totalPages;

  @override
  List<Object?> get props => [items, currentPage, totalPages];
}
