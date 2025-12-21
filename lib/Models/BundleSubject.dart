import 'package:wahaj/Models/Chapter.dart';
import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/Models/File.dart';
import 'package:wahaj/Models/Services.dart';

class BundleSubject {
  final String nameEN;
  final String nameAR;
  final List<Chapter> chapters;
  final List<Video> videos;
  final List<File> files;

  BundleSubject({
    required this.nameAR,
    required this.nameEN,
  required this.chapters,
    required this.videos,
    required this.files,
  });

  factory BundleSubject.fromJson(Map<String, dynamic> json) {
    print(json['files']);
    print("----------------");
    return BundleSubject(
      nameEN: json['name_en'],
      nameAR: json['name_ar'],
      chapters: getChaptersList(json['chapters']),
      videos: getVideosList(json['videos']),
      files: getFilesList(json['files'])
    );
  }
}
