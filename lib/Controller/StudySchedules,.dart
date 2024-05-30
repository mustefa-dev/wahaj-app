import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/StudyPlan.dart';
import 'package:wahaj/Services/API/studySchedules.dart';

class StudySchedulesController extends GetxController {
  StudySchedulesAPI studySchedulesAPI = StudySchedulesAPI();
  List<StudyPlanModal> list = [];

  studyPlan() async {
    list = [];

    await studySchedulesAPI.studySchedules().then((response) async {
      response.data['data'].forEach((item) {
        list.add(StudyPlanModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}