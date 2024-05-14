import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Review.dart';
import 'package:wahaj/Services/API/videos.dart';

class VideoController extends GetxController {
  VideosAPI videosAPI = VideosAPI();
  List<Review> list = [];

  video(String id) async {
    await videosAPI.video(id).then((response) {
      // : {"id":44,
      // "title":"hello world",
      // "is_free":"1",
      // "description_en":"Exclusive video 1",
      // "description_ar":"Exclusive video 1",
      // "like_count":"0",
      // "view_count":"0",
      // "related_type":"App\\Models\\Course",
      // "related_id":"5",
      // "deleted_at":null,
      // "created_at":"2024-04-09T18:56:36.000000Z",
      // "updated_at":"2024-05-01T12:46:19.000000Z",
      // "course_id":"5","favorite_count":"0","video_file_id":null}
      response.data['data'].forEach((item) {
        list.add(Review.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}
