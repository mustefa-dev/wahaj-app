import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/FavoriteFileList.dart';
import 'package:wahaj/Models/FavoriteList.dart';
import 'package:wahaj/Services/API/favorite.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class FavoriteController extends GetxController {
  FavoriteAPI favoriteAPI = FavoriteAPI();
  FavoriteVideoListModal? favoriteList;
  FavoriteFileListModal? fileList;

  bool get hasData => (favoriteList != null && favoriteList!.data.isNotEmpty);
  bool get hasMore => (favoriteList != null && favoriteList!.pagination.currentPage < favoriteList!.pagination.totalPage);

  bool get hasFile => (fileList != null && fileList!.data.isNotEmpty);
  bool get hasMoreFile => (fileList != null && fileList!.pagination.currentPage < fileList!.pagination.totalPage);

  clear() {
    favoriteList = null;
    fileList = null;
  }

  videos() async {
    if(fileList != null && !hasMore) return;

    await favoriteAPI.videos().then((response) async {
      favoriteList = FavoriteVideoListModal.fromJson(favoriteList, response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  files() async {
    print("object");
    if(fileList != null && !hasMoreFile) return;

    await favoriteAPI.files().then((response) async {
      fileList = FavoriteFileListModal.fromJson(fileList, response.data);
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
}