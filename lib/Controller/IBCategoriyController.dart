import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:wahaj/Models/IBCategoryType.dart';
import 'package:wahaj/Models/ScientificExperiment.dart';
import 'package:wahaj/Services/API/ibCategory.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class IBCategoryController extends GetxController {
  IBCategoryAPI ibCategoryAPI = IBCategoryAPI();
  List<IBCategoryTypeModal> list = [];
  List<IBCategoryTypeModal> ar_stories = [];
  List<IBCategoryTypeModal> en_stories = [];
  ScientificExperiment? scientificExperiment;

  bool get hasExperiments => (scientificExperiment != null && scientificExperiment!.experiments.isNotEmpty);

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

  scientificExperiments(int id) async {
    list = [];
    // if 0 - return non acadmic
    // If 1 - return acadmic
    // if not given return both

    await ibCategoryAPI.scientificExperiments(id).then((response) async {
      response.data[ (id == 0) ? 'nonAcademicIbScientificExperiments' : 'academicIbScientificExperiments'].forEach((item) {
        list.add(IBCategoryTypeModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  experimentsDetailsByCategory(String id) async {
    await ibCategoryAPI.experimentsByCategory(id).then((response) async {
      scientificExperiment = ScientificExperiment.fromJson(response.data);
      }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  experimentsDetailsBySubject(String id) async {
    await ibCategoryAPI.experimentsBySubject(id).then((response) async {
      scientificExperiment = ScientificExperiment.fromJson(response.data);
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  stories() async {
    if(ar_stories.isNotEmpty || en_stories.isNotEmpty) return;

    ar_stories = [];
    en_stories = [];
    await ibCategoryAPI.story().then((response) async {
      response.data['arabic_categories'].forEach((item) {
        ar_stories.add(IBCategoryTypeModal.fromJson(item));
      });

      response.data['english_categories'].forEach((item) {
        en_stories.add(IBCategoryTypeModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }


}
