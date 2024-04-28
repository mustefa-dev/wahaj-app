import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Services/API/ibStory.dart';
import 'package:wahaj/models/CustomErrorException.dart';
import 'package:wahaj/models/IBStoryExam.dart';

class IBStoryController extends GetxController {
  IBStoryAPI ibStoryAPI = IBStoryAPI();
  IBStoryExamModal? exam;

  startExam(int id) async {
    if(exam != null) return;

    await ibStoryAPI.randomStory(id).then((response) async {
      exam = IBStoryExamModal.fromJson(response.data);
      }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}
