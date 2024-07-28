import 'package:get/get.dart';
import 'package:wahaj/Models/FavoriteFileList.dart';
import 'package:wahaj/Models/FavoriteList.dart';
import 'package:wahaj/Services/API/subjects.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Subject.dart';

class SubjectController extends GetxController {
  SubjectsAPI subjectsAPI = SubjectsAPI();
  List<Subject> subjects = [];
  FavoriteVideoListModal? favoriteList;
  FavoriteFileListModal? fileList;

  bool get hasData => (favoriteList != null && favoriteList!.data.isNotEmpty);
  bool get hasMore => (favoriteList != null && favoriteList!.pagination.currentPage < favoriteList!.pagination.totalPage);

  bool get hasFile => (fileList != null && fileList!.data.isNotEmpty);
  bool get hasMoreFile => (fileList != null && fileList!.pagination.currentPage < fileList!.pagination.totalPage);

  int selected = 0;

  getSubjectsList() async {
    if(subjects.isNotEmpty) return;

    await subjectsAPI.subjectsWithCourses().then((response) {
      response.data.forEach((item) {
        subjects.add(Subject.fromJson(item));
      });
      selected = subjects.isNotEmpty ? subjects[0].id : 0;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  getFavoriteFiles(int id) async {
    await subjectsAPI.favoredFiles(id.toString()).then((response) {
      fileList = FavoriteFileListModal.fromJson(fileList, response.data['files']);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  clear() {
    favoriteList = null;
    fileList = null;
  }



}