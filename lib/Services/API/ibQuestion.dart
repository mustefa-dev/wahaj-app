import 'package:wahaj/Services/API/DIO/client.dart';

class IBQuestionAPI {
  DioClient dioClient = DioClient();

  Future categoryAndLevel(String id, String level, int? count) async {
    return await dioClient.dio.get('ib-questions/by-category-and-level?ib_category_id=$id&level=$level${count != null ? '&question_count=$count' : ''}');
  }

  Future questions(String id) async {
    return await dioClient.dio.get('ib-questions/$id');
  }

}