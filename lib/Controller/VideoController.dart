import 'package:get/get.dart';
import 'package:wahaj/Models/CourseVideo.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Video.dart';
import 'package:wahaj/Services/API/videos.dart';

class VideoController extends GetxController {
  VideosAPI videosAPI = VideosAPI();

  video(String id) async {
    return await videosAPI.video(id).then((response) {
     return CourseVideo.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
