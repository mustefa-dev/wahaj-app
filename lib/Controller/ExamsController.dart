import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Services/API/exam.dart';
import 'package:wahaj/models/CustomErrorException.dart';

class ExamsController extends GetxController {
  ExamsAPI examsAPI = ExamsAPI();
  List<dynamic> list = [];

  exams() async {
    await examsAPI.exams().then((response) async {
      // list = response.data;
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}