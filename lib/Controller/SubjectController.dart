import 'package:get/get.dart';
import 'package:wahaj/Controller/AuthorizationController.dart';
import 'package:wahaj/Models/FavoriteFileList.dart';
import 'package:wahaj/Models/FavoriteList.dart';
import 'package:wahaj/Services/API/subjects.dart';
import 'package:wahaj/Models/Subject.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class SubjectController extends GetxController {
  SubjectsAPI subjectsAPI = SubjectsAPI();
  List<Subject> subjects = [];
  FavoriteVideoListModal? favoriteList;
  FavoriteFileListModal? fileList;

  bool get hasData => (favoriteList != null && favoriteList!.data.isNotEmpty);
  bool get hasMore => (favoriteList != null && favoriteList!.pagination.currentPage < favoriteList!.pagination.totalPage);

  bool get hasFile => (fileList != null && fileList!.data.isNotEmpty);
  bool get hasMoreFile => (fileList != null && fileList!.pagination.currentPage < fileList!.pagination.totalPage);

  String selected = '';

  /// Get subjects list filtered by student's stage.
  /// If student has no stage, returns all subjects.
  getSubjectsList() async {
    if (subjects.isNotEmpty) return;

    try {
      // Get student's stageId from AuthorizationController
      final AuthorizationController authController = Get.find();
      final stageId = authController.stageId;

      // Fetch subjects by stage (or all if stageId is null)
      final response = await subjectsAPI.subjectsByStage(stageId);
      if (response.data != null) {
        for (var item in response.data) {
          subjects.add(Subject.fromJson(item));
        }
        selected = subjects.isNotEmpty ? subjects[0].id : '';
      }
    } catch (e) {
      print('SubjectController error: $e');
    }
  }

  /// Force refresh subjects list (clears cache and refetches)
  refreshSubjectsList() async {
    subjects.clear();
    selected = '';
    await getSubjectsList();
  }

  getFavoriteFiles(String id) async {
    await subjectsAPI.favoredFiles(id).then((response) {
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