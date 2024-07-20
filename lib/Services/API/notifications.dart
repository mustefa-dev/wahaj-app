import 'package:wahaj/Services/API/DIO/client.dart';

class NotificationAPI {
  DioClient dioClient = DioClient();

  Future notifications() async {
    return await dioClient.dio.get('notifications/for-auth-user');
  }
}


