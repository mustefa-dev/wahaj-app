import 'package:wahaj/Services/API/DIO/client.dart';

class VideosAPI {
  DioClient dioClient = DioClient();

  Future video(String id) async {
    return await dioClient.dio.get('videos/$id/with-details');
  }

  Future comments(String id) async {
    return await dioClient.dio.get('videos/$id/comments');
  }
}