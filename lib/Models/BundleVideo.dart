import 'package:wahaj/Models/File.dart';
import 'package:wahaj/Models/Services.dart';

class BundleVideo {
  final String id;
  final String isFree;
  final String title;
  final String thumbnailPath;
  final String url;
  final String duration;
  final String descriptionEN;
  final String descriptionAR;
  String likeCount;
  String favoriteCount;
  final String viewCount;
  final List<File> files;
  String isFavorite;
  String isLiked;

  BundleVideo(
      {required this.id,
      required this.title,
      required this.thumbnailPath,
      required this.url,
      required this.duration,
      required this.isFree,
      required this.descriptionEN,
      required this.descriptionAR,
      required this.likeCount,
      required this.viewCount,
      required this.favoriteCount,
      required this.files,
      required this.isFavorite,
      required this.isLiked});

  factory BundleVideo.fromJson(Map<String, dynamic> json) {
    return BundleVideo(
      id: json['id'].toString(),
      url: json['url'] ?? '',
      title: json['title'] ?? '',
      thumbnailPath: json['thumbnail_path'] ?? '',
      duration: json['duration'] ?? '00:00',
      descriptionAR: json['description_ar'] ?? '',
      descriptionEN: json['description_en'] ?? '',
      isFree: json['is_free'].toString(),
      likeCount: json['like_count'].toString(),
      favoriteCount: json['favorite_count'].toString(),
      viewCount: json['view_count'].toString(),
      files: getFilesList(json['files'] ?? []),
      isFavorite: json['is_favorite'].toString(),
      isLiked: json['is_liked'].toString()
    );
  }
}
