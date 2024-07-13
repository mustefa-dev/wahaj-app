import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:wahaj/Models/CommentList.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Services/API/videos.dart';

class VideoController extends GetxController {
  VideosAPI videosAPI = VideosAPI();
  CommentListModal? commentList;
  late VideoPlayerController controller;
  bool get hasData => (commentList != null && commentList!.data.isNotEmpty);
  bool get hasMore => (commentList != null && commentList!.data.isNotEmpty && commentList!.pagination.currentPage < commentList!.pagination.totalPage);

  initializedController(String url) {
    controller = VideoPlayerController.networkUrl(
      Uri.parse(url),
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );

    controller.setLooping(true);
    controller.initialize();

  }

  video(String id) async {
    return await videosAPI.video(id).then((response) async {
      commentList = null;
      await comments(id);
     return CourseVideo.fromJson(response.data);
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
