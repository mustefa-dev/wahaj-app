import 'package:dio/dio.dart';
import 'package:wahaj/Services/API/DIO/client.dart';

class CommentsAPI {
  DioClient dioClient = DioClient();

  Future comments() async {
    return await dioClient.dio.get('comments');
  }

  Future create(String text, String user, String video) async {
    print(text);
    FormData form = FormData();
    form.fields.add(MapEntry('text', text));
    form.fields.add(MapEntry('user_id', user));
    form.fields.add(MapEntry('video_id', video));
    print(form.fields);
    return await dioClient.dio.post('comments', data: form);
  }

  Future delete(String id) async {
    return await dioClient.dio.delete('comments/$id');
  }

  Future update(String id, String text, String user, String video) async {
    FormData form = FormData();
    form.fields.add(MapEntry('Text', text));
    form.fields.add(MapEntry('user_id', user));
    form.fields.add(MapEntry('video_id', video));
    return await dioClient.dio.post('comments/$id', data: form);
  }

}