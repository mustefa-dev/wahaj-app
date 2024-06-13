import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Services/API/ibQuestion.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class IBQuestionsController extends GetxController {
  IBQuestionAPI ibQuestionAPI = IBQuestionAPI();
  List<Question> list = [];

  categoryAndLevelQuestion(String id, String level, int? count) async {
    list = [];
    return await ibQuestionAPI.categoryAndLevel(id, level, count).then((response) async {
      response.data.forEach((item) {
        list.add(Question.fromJson(item));
      });
      return list;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  questions(String id) async {
    list = [];
    await ibQuestionAPI.questions(id).then((response) async {
      list.add(Question.fromJson(response.data));
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}
