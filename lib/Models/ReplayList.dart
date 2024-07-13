import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Replay.dart';
import 'package:wahaj/Models/Services.dart';

class ReplayListModal {
  final List<Replay> data;
  final PaginationModal pagination;

  ReplayListModal({
    required this.data,
    required this.pagination
  });

  factory ReplayListModal.fromJson(ReplayListModal? item,Map<String, dynamic> json) {
    return ReplayListModal(
      data: (json['data'].length > 0) ? getReplayList(item, json['data']) : [],
      pagination: PaginationModal.fromJson(json['pagination']),

    );
  }
}
