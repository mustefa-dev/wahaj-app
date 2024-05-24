import 'package:wahaj/Services/API/DIO/client.dart';

class IBStoryAPI {
  DioClient dioClient = DioClient();

  Future randomStory(String id) async {
    return await dioClient.dio.get('ib-stories/categories/$id/start-exam');
  }


}