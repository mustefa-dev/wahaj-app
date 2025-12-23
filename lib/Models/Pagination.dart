class PaginationModal {
  final int total;
  final int count;
  final int perPage;
  final int currentPage;
  final int totalPage;

  PaginationModal(
      {required this.total,
      required this.count,
      required this.perPage,
      required this.currentPage,
      required this.totalPage});

  factory PaginationModal.fromJson(Map<String, dynamic> json) {
    return PaginationModal(
      total: json['total'] ?? 0,
      count: json['count'] ?? 0,
      perPage: json['per_page'] ?? 20,
      currentPage: json['current_page'] ?? 1,
      totalPage: json['total_pages'] ?? 1,
    );
  }
}
