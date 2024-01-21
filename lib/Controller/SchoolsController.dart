import 'package:get/get.dart';
import 'package:wahaj/Services/API/school.dart';
import 'package:wahaj/models/CustomErrorException.dart';
import 'package:wahaj/models/Information.dart';

class SchoolsController extends GetxController {
  SchoolsAPI schoolsAPI = SchoolsAPI();
  List<Information> schools = [];

  schoolsList() async {
    if(schools.isNotEmpty) return;

    await schoolsAPI.schools().then((response) async {
      response.data.forEach((item) {
        schools.add(Information(id: item["id"], title: Get.locale!.languageCode == "ar" ? item["name_ar"] : item["name_en"]));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}