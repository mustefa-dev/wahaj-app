import 'package:get/get.dart';
import 'package:wahaj/Services/API/stages.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/Information.dart';

class StagesController extends GetxController {
  StagesAPI stagesAPI = StagesAPI();
  List<Information> stages = [];

  stageList() async {
    if(stages.isNotEmpty) return;

    await stagesAPI.stages().then((response) async {
      response.data.forEach((item) {
        stages.add(Information(id: item["id"].toString(), title: Get.locale!.languageCode == "ar" ? item["name_ar"] : item["name_en"]));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}