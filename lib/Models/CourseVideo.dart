import 'package:wahaj/Models/Comment.dart';
import 'package:wahaj/Models/File.dart';
import 'package:wahaj/Models/Pagination.dart';
import 'package:wahaj/Models/Services.dart';

class CourseVideo {
  final String id;
  final String isFree;
  final String title;
  final String thumbnailPath;
  final String url;
  final String duration;
  final String descriptionEN;
  final String descriptionAR;
  String likeCount;
  final String viewCount;
  final List<File> files;
  final List<Comment> comments;
  final PaginationModal pagination;

  CourseVideo(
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
      required this.files,
      required this.comments,
      required this.pagination});

  factory CourseVideo.fromJson(Map<String, dynamic> json) {
    return CourseVideo(
        id: json['id'].toString(),
        url: json['url'],
        title: json['title'],
        thumbnailPath: json['thumbnail_path'],
        duration: json['duration'],
        descriptionAR: json['description_ar'],
        descriptionEN: json['description_en'],
        isFree: json['is_free'].toString(),
        likeCount: json['like_count'].toString(),
        viewCount: json['view_count'].toString(),
        files: getFilesList(json['files']),
        comments: getCommentsList(json['comments']),
        pagination: PaginationModal.fromJson(json['pagination']));
  }
}
