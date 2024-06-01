import 'package:wahaj/Services/API/DIO/client.dart';

class IBCategoryAPI {
  DioClient dioClient = DioClient();

  Future informationQuestion() async {
    return await dioClient.dio.get('ib-categories/by-type/question');
  }

  Future scientificExperiments(int id) async {
    return await dioClient.dio.get('ib-categories/scientific-experiments-by-academic-status?academic_status=$id');
  }

  Future story() async {
    return await dioClient.dio.get('ib-categories/by-story-language');
  }

  Future experimentsByCategory(String id) async {
    return await dioClient.dio.get('ib-scientific-experiments/by-category/$id');
  }

  Future experimentsBySubject(String id) async {
    return await dioClient.dio.get('ib-scientific-experiments/by-subject/$id');
  }

}