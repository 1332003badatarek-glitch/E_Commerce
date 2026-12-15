class PaginatedData<T> {
  final List<T> items;
  final int currentPage;
  final int totalPages;

  const PaginatedData({
    required this.items,
    required this.currentPage,
    required this.totalPages,
  });

  bool get hasNextPage => currentPage < totalPages;
}
