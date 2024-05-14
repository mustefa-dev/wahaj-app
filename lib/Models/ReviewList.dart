import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Review.dart';
import 'package:wahaj/Models/Services.dart';

class ReviewListModal {
  final List<Review> data;
  final PaginationModal pagination;

  ReviewListModal({
    required this.data,
    required this.pagination
});

  factory ReviewListModal.fromJson(ReviewListModal? item,Map<String, dynamic> json) {
    return ReviewListModal(
        data: (json['data'].length > 0) ? getReviewList(item, json['data']) : [],
        pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}