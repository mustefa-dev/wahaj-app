import 'package:wahaj/models/Topic.dart';
import 'package:wahaj/models/Video.dart';
import 'package:wahaj/models/file.dart';
import 'package:wahaj/models/services.dart';

class Chapter {
  final String nameEN;
  final String nameAR;
  final String sequence;
  final int percentage;
  final List<Video> videos;
  final List<File> files;
  final List<Topic> topics;

  Chapter({
    required this.nameAR,
    required this.nameEN,
    required this.sequence,
    required this.percentage,
    required this.videos,
    required this.files,
    required this.topics
  });

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      sequence: json['sequence'],
      percentage: json['percentage'].round(),
      videos: getVideosList(json['videos']),
      files: getFilesList(json['files']),
      topics: getTopicsList(json['topics'])
    );
  }
}