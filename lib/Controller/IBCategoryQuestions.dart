import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/Question.dart';
import 'package:wahaj/Services/API/ibQuestion.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class IBQuestionsController extends GetxController {
  IBQuestionAPI ibQuestionAPI = IBQuestionAPI();
  List<dynamic> list = [];
  Question? question;

  categoryAndLevelQuestion(String id, String level, int? count) async {
    list = [];
    await ibQuestionAPI.categoryAndLevel(id, level, count).then((response) async {
      response.data.forEach((item) {
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  questions(String id) async {
    await ibQuestionAPI.questions(id).then((response) async {
      question = Question.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}
