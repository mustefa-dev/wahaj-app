import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Services/API/ibQuestion.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class IBQuestionsController extends GetxController {
  IBQuestionAPI ibQuestionAPI = IBQuestionAPI();
  List<dynamic> list = [];

  categoryAndLevelQuestion(String id, String level, int? count) async {
    list = [];
    await ibQuestionAPI.categoryAndLevel(id, level, count).then((response) async {
      response.data.forEach((item) {
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}
