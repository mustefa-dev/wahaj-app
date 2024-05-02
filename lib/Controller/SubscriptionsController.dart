import 'package:get/get.dart';
import 'package:wahaj/Models/CustomErrorException.dart';
import 'package:wahaj/Models/SubscriptionModal.dart';
import 'package:wahaj/Services/API/subscriptions.dart';

class SubscriptionsController extends GetxController {
  SubscriptionsAPI subscriptionsAPI = SubscriptionsAPI();
  List<SubscriptionModal> list = [];

  getSubscriptionList() async {
    if(list.isNotEmpty) return;

    await subscriptionsAPI.subscriptionsDetails().then((response) {
      response.data['subscriptions'].forEach((item) {
        list.add(SubscriptionModal.fromJson(item));
      });
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  subscribe(String code) async {
    await subscriptionsAPI.subscribe(code).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

  subscriptionFeature(String id) async {
    await subscriptionsAPI.features(id).then((response) {
    }).catchError((onError) {
      throw CustomErrorException(onError).toString();
    });
  }

}