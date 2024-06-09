import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Services/API/favorite.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class FavoriteController extends GetxController {
  FavoriteAPI favoriteAPI = FavoriteAPI();
  List<dynamic> list = [];

  courses() async {
    await favoriteAPI.courses().then((response) async {
      // list = response.data;
      // {"data":[],"pagination":{"total":0,"count":0,"per_page":15,"current_page":1,"total_pages":1}}
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Favorite files end points
  makeFileFavorite(String id) async {
    await favoriteAPI.file(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeFileBySubjectFavorite(String id) async {
    await favoriteAPI.fileBySubject(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeFileByChapterFavorite(String id) async {
    await favoriteAPI.fileByChapter(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeFileByTopicFavorite(String id) async {
    await favoriteAPI.fileByTopic(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  // Favorite videos end points
  makeVideoFavorite(String id) async {
    return await favoriteAPI.video(id).then((response) async {
      return response.data;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeVideoBySubjectFavorite(String id) async {
    await favoriteAPI.videoBySubject(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeVideoByChapterFavorite(String id) async {
    await favoriteAPI.videoByChapter(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  makeVideoByTopicFavorite(String id) async {
    await favoriteAPI.videoByTopic(id).then((response) async {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}