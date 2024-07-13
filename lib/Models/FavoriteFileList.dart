import 'package:wahaj/Models/FavoriteFile.dart';
import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';

class FavoriteFileListModal {
  final List<FavoriteFile> data;
  final PaginationModal pagination;

  FavoriteFileListModal({
    required this.data,
    required this.pagination
  });

  factory FavoriteFileListModal.fromJson(FavoriteFileListModal? item,Map<String, dynamic> json) {
    return FavoriteFileListModal(
      data: (json['data'].length > 0) ? getFavoriteFileList(item, json['data']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}