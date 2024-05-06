import 'package:get/get.dart';
import 'package:wahaj/Models/Notification.dart';
import 'package:wahaj/Services/API/notifications.dart';
import 'package:wahaj/Models/CustomErrorException.dart';

class NotificationsController extends GetxController {
  NotificationAPI notificationAPI = NotificationAPI();
  List<NotificationModal> list = [];

  notificationsList() async {
    if(list.isNotEmpty) return;

    await notificationAPI.notifications().then((response) {
      response.data['data'].forEach((item) {
        list.add(NotificationModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }
}