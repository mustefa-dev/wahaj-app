import 'package:wahaj/Models/Favorite.dart';
import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';

class FavoriteVideoListModal {
  final List<FavoriteVideo> data;
  final PaginationModal pagination;

  FavoriteVideoListModal({
    required this.data,
    required this.pagination
  });

  factory FavoriteVideoListModal.fromJson(FavoriteVideoListModal? item,Map<String, dynamic> json) {
    return FavoriteVideoListModal(
      data: (json['data'].length > 0) ? getFavoriteVideoList(item, json['data']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}