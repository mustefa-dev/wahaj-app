import 'package:get/get.dart';
import 'package:wahaj/Models/CommentList.dart';
import 'package:wahaj/Models/BundleVideo.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/API/videos.dart';

class VideoController extends GetxController {
  VideosAPI videosAPI = VideosAPI();
  CommentListModal? commentList;
  bool get hasData => (commentList != null && commentList!.data.isNotEmpty);
  bool get hasMore => (commentList != null && commentList!.data.isNotEmpty && commentList!.pagination.currentPage < commentList!.pagination.totalPage);

  video(String id) async {
    return await videosAPI.video(id).then((response) async {
      commentList = null;
      await comments(id);
     return BundleVideo.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  comments(String id) async {
    await videosAPI.comments(id).then((response) {
      commentList = CommentListModal.fromJson(commentList, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
