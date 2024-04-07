import 'package:wahaj/Services/API/DIO/client.dart';

class UserSessionAPI {
  DioClient dioClient = DioClient();

  Future sessions() async {
    return await dioClient.dio.get('user-sessions/for-auth-user');
  }
}