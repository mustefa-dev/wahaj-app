import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/MinisterialQuestion.dart';
import 'package:wahaj/Models/SavedFoldersRecord.dart';
import 'package:wahaj/Services/API/ministerialQuestion.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class MinisterialQuestionsController extends GetxController {
  MinisterialQuestionsAPI ministerialQuestionsAPI = MinisterialQuestionsAPI();
  List<MinisterialQuestion> list = [];
  List<SavedFoldersRecord> get ministries => list.where((element) => element.isCheckCenter == "0").map((e) => SavedFoldersRecord(title: e.name, description: e.description, path: e.path, icon: "icon", subtitle: "${e.from} - ${e.to}", favorite: false)).toList();
  List<SavedFoldersRecord> get checkCenter => list.where((element) => element.isCheckCenter == "1").map((e) => SavedFoldersRecord(title: e.name, description: e.description, path: e.path, icon: "icon", subtitle: "${e.from} - ${e.to}", favorite: false)).toList();

  questions() async {
    if(list.isNotEmpty) return;

    await ministerialQuestionsAPI.questions().then((response) async {
      response.data['data'].forEach((item) {
        list.add(MinisterialQuestion.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}
