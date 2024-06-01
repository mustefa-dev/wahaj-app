import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/Models/File.dart';
import 'package:wahaj/Models/Services.dart';

class Topic {
  final String nameEN;
  final String nameAR;
  final String sequence;
  final List<Video> videos;
  final List<File> files;

  Topic({
    required this.nameAR,
    required this.nameEN,
    required this.sequence,
    required this.videos,
    required this.files,
  });

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      sequence: json['sequence'].toString(),
      videos: getVideosList(json['videos']),
      files: getFilesList(json['files']),
    );
  }

}