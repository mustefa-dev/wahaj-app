import 'package:wahaj/Models/Services.dart';
import 'package:wahaj/Models/Video.dart';

class IBScientificExperiment {
  final String id;
  final String text;
  final String isAcademic;
  final String createdAt;
  final List<dynamic> files;
  final List<Video> videos;

  IBScientificExperiment({
    required this.id,
    required this.text,
    required this.isAcademic,
    required this.createdAt,
    required this.files,
    required this.videos
  });

  factory IBScientificExperiment.fromJson(Map<String, dynamic> json) {
    print(json['videos']);
    return IBScientificExperiment(
      id: json['id'].toString(),
      text: json['text'],
      isAcademic: json['is_academic'].toString(),
      createdAt: json['created_at'],
      videos: getVideosList(json['videos']),
      files: json['files']
    );
  }

}