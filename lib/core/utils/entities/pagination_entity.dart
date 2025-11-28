class PaginationEntity {
  final int total;
  final int page;
  final int limit;
  final int lastPage;

  PaginationEntity({
    required this.total,
    required this.page,
    required this.limit,
    required this.lastPage,
  });
}
