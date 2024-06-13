import 'package:wahaj/Models/Favorite.dart';
import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';

class FavoriteListModal {
  final List<Favorite> data;
  final PaginationModal pagination;

  FavoriteListModal({
    required this.data,
    required this.pagination
  });

  factory FavoriteListModal.fromJson(FavoriteListModal? item,Map<String, dynamic> json) {
    return FavoriteListModal(
      data: (json['data'].length > 0) ? getFavoriteList(item, json['data']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}