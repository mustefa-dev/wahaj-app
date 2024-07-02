import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class CommentsAPI {
  DioClient dioClient = DioClient();

  Future comments() async {
    return await dioClient.dio.get('comments');
  }

  Future create(String text, String user, String video) async {
    FormData form = FormData();
    form.fields.add(MapEntry('text', text));
    form.fields.add(MapEntry('user_id', user));
    form.fields.add(MapEntry('video_id', video));
    return await dioClient.dio.post('comments', data: form);
  }

  Future replays(String id) async {
    return await dioClient.dio.get('comment-replays/$id/comments');
  }

  Future replay(String text, String id) async {
    FormData form = FormData();
    form.fields.add(MapEntry('text', text));
    form.fields.add(MapEntry('user_comment_id', id));
    return await dioClient.dio.post('comment-replays', data: form);
  }

}
