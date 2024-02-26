import 'package:wahaj/models/Chapter.dart';
import 'package:wahaj/models/Video.dart';
import 'package:wahaj/models/file.dart';
import 'package:wahaj/models/services.dart';

class Subject {
  final String nameEN;
  final String nameAR;
  final List<Chapter> chapters;
  final List<Video> videos;
  final List<File> files;

Subject({
    required this.nameAR,
    required this.nameEN,
  required this.chapters,
    required this.videos,
    required this.files,
  });

  factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      chapters: getChaptersList(json['chapters']),
      videos: getVideosList(json['videos']),
      files: getFilesList(json['files'])
    );
  }
}