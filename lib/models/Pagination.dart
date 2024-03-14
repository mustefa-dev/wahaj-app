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
      total: json['total'],
      count: json['count'],
      perPage: json['per_page'],
      currentPage: json['current_page'],
      totalPage: json['total_pages'],
    );
  }
}
