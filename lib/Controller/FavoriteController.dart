import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/FavoriteList.dart';
import 'package:wahaj/Services/API/favorite.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class FavoriteController extends GetxController {
  FavoriteAPI favoriteAPI = FavoriteAPI();
  FavoriteListModal? favoriteList;

  bool get hasData => (favoriteList != null && favoriteList!.data.isNotEmpty);

  videos() async {
    await favoriteAPI.videos().then((response) async {
      favoriteList = FavoriteListModal.fromJson(favoriteList, response.data);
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

  // Like Videos
  likeVideo(String id) async {
    return await favoriteAPI.like(id).then((response) async {
      return response.data;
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