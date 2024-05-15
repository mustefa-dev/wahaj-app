import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/IBCategoryType.dart';
import 'package:wahaj/Services/API/ibCategory.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class IBCategoryController extends GetxController {
  IBCategoryAPI ibCategoryAPI = IBCategoryAPI();
  List<IBCategoryTypeModal> list = [];

  informationQuestion() async {
    list = [];
    await ibCategoryAPI.informationQuestion().then((response) async {
      response.data.forEach((item) {
        list.add(IBCategoryTypeModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  scientificExperiments() async {
    list = [];
    await ibCategoryAPI.scientificExperiments().then((response) async {
      response.data['nonAcademicIbScientificExperiments'].forEach((item) {
        list.add(IBCategoryTypeModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  stories(String lang) async {
    list = [];
    await ibCategoryAPI.story().then((response) async {
      response.data['${lang}_categories'].forEach((item) {
        list.add(IBCategoryTypeModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}
