import 'package:wahaj/Services/API/DIO/client.dart';

class FavoriteAPI {
  DioClient dioClient = DioClient();

  Future videos() async {
    return await dioClient.dio.get('videos/auth/favored');
  }

  Future files() async {
    return await dioClient.dio.get('files/auth/favored');
  }

  Future file(String id) async {
    return await dioClient.dio.post('files/$id/toggle-favorite');
  }

  Future video(String id) async {
    return await dioClient.dio.post('videos/$id/toggle-favorite');
  }

  Future like(String id) async {
    return await dioClient.dio.post('videos/$id/toggle-like');
  }
}