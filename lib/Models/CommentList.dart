import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';

class CommentListModal {
  final List<Comment> data;
  final PaginationModal pagination;

  CommentListModal({
    required this.data,
    required this.pagination
  });

  factory CommentListModal.fromJson(CommentListModal? item,Map<String, dynamic> json) {
    return CommentListModal(
      data: (json['data'].length > 0) ? getCommentList(item, json['data']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}