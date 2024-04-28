import 'package:wahaj/Services/API/DIO/client.dart';

class IBQuestionAPI {
  DioClient dioClient = DioClient();

  Future categoryAndLevel(int id, String level, int? count) async {
    return await dioClient.dio.get('ib-categories/by-category-and-level?ib_category_id=$id&level=$level${count != null ? 'l&question_count=$count' : ''}');
  }


}