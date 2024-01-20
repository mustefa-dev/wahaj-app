import 'package:get/get.dart';
import 'package:wahaj/Services/API/stages.dart';
import 'package:wahaj/models/CustomErrorException.dart';
import 'package:wahaj/models/informationModal.dart';

class StagesController extends GetxController {
  StagesAPI stagesAPI = StagesAPI();
  List<InformationModal> stages = [];

  stageList() async {
    if(stages.isNotEmpty) return;

    await stagesAPI.stages().then((response) async {
      response.data.forEach((item) {
        stages.add(InformationModal(id: item["id"], title: Get.locale!.languageCode == "ar" ? item["name_ar"] : item["name_en"]));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}