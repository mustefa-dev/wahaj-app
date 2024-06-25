import 'package:wahaj/Services/API/DIO/client.dart';

class FavoriteAPI {
  DioClient dioClient = DioClient();

  Future courses() async {
    return await dioClient.dio.get('courses/favored');
  }

  Future videos() async {
    return await dioClient.dio.get('videos/auth/favored');
  }

  Future file(String id) async {
    return await dioClient.dio.post('files/$id/toggle-favorite');
  }

  Future fileBySubject(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-files');
  }

  Future fileByChapter(String id) async {
    return await dioClient.dio.get('chapters/$id/favored-files');
  }

  Future fileByTopic(String id) async {
    return await dioClient.dio.get('topics/$id/favored-files');
  }

  Future video(String id) async {
    return await dioClient.dio.post('videos/$id/toggle-favorite');
  }

  Future like(String id) async {
    return await dioClient.dio.post('videos/$id/toggle-like');
  }

  Future videoBySubject(String id) async {
    return await dioClient.dio.get('subjects/$id/favored-videos');
  }

  Future videoByChapter(String id) async {
    return await dioClient.dio.get('chapters/$id/favored-videos');
  }

  Future videoByTopic(String id) async {
    return await dioClient.dio.get('topics/$id/favored-videos');
  }
}